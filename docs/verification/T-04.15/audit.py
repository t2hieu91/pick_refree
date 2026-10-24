"""Offline metadata-only candidate wheel audit. Never import candidate packages."""
import base64
import csv
import email
import hashlib
import io
import json
import os
import platform
import stat
import sys
import zipfile
from datetime import datetime, timezone
from pathlib import Path, PurePosixPath

ROOT = Path(r'D:\Projects\pick_refree')
EV = ROOT/'docs/verification/T-04.15'
DOWNLOAD = ROOT/'.tools/downloads/t04-backend-download-001'
PIP = ROOT/'.tools/python-3.14.9/Lib/ensurepip/_bundled/pip-26.2.2-py3-none-any.whl'
PIP_SHA = 'fd7f4dfa8190e014013b9f08f3e973f4e4c26ffd179a204895533a7254813a70'
ROOTS = ['fastapi==0.162.0','sqlalchemy==2.1.6','alembic==1.20.1',
         'psycopg[binary]==3.3.6','uvicorn==0.54.0','httpx==0.28.1','pytest==9.1.1']


def sha(data):
    return hashlib.sha256(data).hexdigest()


def safe(path):
    assert path.is_absolute() and path.is_relative_to(ROOT) and '..' not in path.parts
    for ancestor in reversed((path, *path.parents)):
        if ancestor.exists():
            assert not ancestor.lstat().st_file_attributes & 0x400, str(ancestor)


def create(path, value):
    safe(path)
    data = (json.dumps(value, ensure_ascii=False, indent=2)+'\n').encode('utf-8')
    with path.open('xb') as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())


def run():
    assert Path.cwd() == ROOT
    assert sys.version_info[:3] == (3, 14, 9)
    assert sys.platform == 'win32' and platform.machine().upper() == 'AMD64'
    assert Path(sys.executable).resolve() == ROOT/'.tools/python-3.14.9/python.exe'
    for path in (PIP, EV, DOWNLOAD):
        safe(path)
    assert sha(PIP.read_bytes()) == PIP_SHA
    # This parser is existing pinned tooling, not the downloaded packaging candidate.
    sys.path.insert(0, str(PIP))
    from pip._vendor.packaging.markers import default_environment
    from pip._vendor.packaging.requirements import Requirement
    from pip._vendor.packaging.specifiers import SpecifierSet
    from pip._vendor.packaging.tags import sys_tags
    from pip._vendor.packaging.utils import canonicalize_name, parse_wheel_filename
    from pip._vendor.packaging.version import Version

    approval_path = EV/'manifest-review-001.json'
    approval = json.loads(approval_path.read_bytes())
    assert approval['result'] == 'APPROVED_OFFLINE_BACKEND_WHEEL_AUDIT_ONLY'
    pins = {item['path']:item['sha256'] for item in approval['fingerprints']}
    manifest_ref = 'contracts/task-manifests/T-04.15.json'
    manifest = json.loads((ROOT/manifest_ref).read_bytes())
    required = {manifest_ref, 'docs/verification/T-04.15/audit.py',
                PIP.relative_to(ROOT).as_posix(), *manifest['input_files'],
                *manifest['authority_refs'], manifest['impact_ref'], 'plan.md', 'requirement.md'}
    inventory = json.loads((DOWNLOAD/'wheel-inventory.json').read_bytes())
    required.update((DOWNLOAD/'wheels'/v['filename']).relative_to(ROOT).as_posix() for v in inventory)
    assert required <= pins.keys()
    for relative, digest in pins.items():
        path = ROOT/relative
        safe(path)
        assert sha(path.read_bytes()) == digest, relative
    s = json.loads((ROOT/'docs/task-status.json').read_bytes())
    task = s['tasks']['T-04.15']
    assert s['state_revision'] == 172 and task['status'] == 'IN_PROGRESS'
    assert task['attempt_id'] == 'T-04.15-A01'
    assert task['manifest_fingerprint'] == sha((ROOT/manifest_ref).read_bytes())
    claim = json.loads((EV/'claim-result.json').read_bytes())
    assert sha((ROOT/'docs/task-status.json').read_bytes()) == claim['state_sha256']
    receipt = json.loads((DOWNLOAD/'download-result.json').read_bytes())
    assert receipt['exit_code'] == 0 and receipt['requested'] == ROOTS
    assert len(inventory) == 30
    names = [v['filename'] for v in inventory]
    assert len(set(names)) == len(names)
    assert {p.name for p in (DOWNLOAD/'wheels').iterdir()} == set(names)
    host_tags = set(sys_tags())
    packages = {}
    expanded_total = 0
    for item in inventory:
        filename = item['filename']
        assert PurePosixPath(filename).name == filename and '\\' not in filename
        path = DOWNLOAD/'wheels'/filename
        safe(path)
        data = path.read_bytes()
        assert len(data) <= 64*1024*1024
        assert len(data) == item['bytes'] and sha(data) == item['sha256']
        dist_name, version, build, tags = parse_wheel_filename(filename)
        assert tags & host_tags, filename
        assert not version.is_prerelease and not version.is_devrelease
        with zipfile.ZipFile(io.BytesIO(data)) as archive:
            entries = archive.infolist()
            assert len(entries) <= 20000
            expanded = sum(v.file_size for v in entries)
            assert expanded <= 128*1024*1024
            expanded_total += expanded
            assert expanded_total <= 512*1024*1024
            all_names = [v.filename for v in entries]
            assert len({v.casefold() for v in all_names}) == len(all_names)
            for entry in entries:
                n = entry.filename
                assert n and not n.startswith('/') and '\\' not in n and ':' not in n
                assert '..' not in PurePosixPath(n).parts and '\x00' not in n
                assert entry.flag_bits & 1 == 0
                mode = (entry.external_attr >> 16) & 0xFFFF
                assert stat.S_IFMT(mode) in (0, stat.S_IFREG, stat.S_IFDIR)
                assert entry.external_attr & 0x400 == 0
            files = {entry.filename for entry in entries if not entry.is_dir()}
            dist_dirs = {n.split('/')[0] for n in files if n.split('/')[0].endswith('.dist-info')}
            assert len(dist_dirs) == 1
            dist_dir = next(iter(dist_dirs))
            directory_name, directory_version = dist_dir[:-10].rsplit('-', 1)
            assert canonicalize_name(directory_name) == dist_name
            assert Version(directory_version) == version
            meta_path, wheel_path, record_path = (dist_dir+'/'+v for v in ('METADATA','WHEEL','RECORD'))
            assert {meta_path, wheel_path, record_path} <= files
            meta = email.message_from_bytes(archive.read(meta_path))
            wheel = email.message_from_bytes(archive.read(wheel_path))
            assert canonicalize_name(meta['Name']) == dist_name and Version(meta['Version']) == version
            assert not meta.get_all('Dynamic', [])
            assert wheel['Wheel-Version'] == '1.0'
            from pip._vendor.packaging.tags import parse_tag
            recorded_tags = set()
            for value in wheel.get_all('Tag', []):
                recorded_tags.update(parse_tag(value))
            assert recorded_tags == tags
            python_spec = meta['Requires-Python'] or ''
            assert SpecifierSet(python_spec).contains('3.14.9')
            rows = list(csv.reader(io.StringIO(archive.read(record_path).decode('utf-8'))))
            assert all(len(row) == 3 for row in rows)
            assert len({row[0] for row in rows}) == len(rows)
            assert {row[0] for row in rows} == files
            for n, digest, size in rows:
                content = archive.read(n)
                if n == record_path:
                    assert digest == size == ''
                else:
                    assert digest.startswith('sha256=')
                    expected = base64.urlsafe_b64encode(hashlib.sha256(content).digest()).rstrip(b'=').decode('ascii')
                    assert digest == 'sha256='+expected and int(size) == len(content), n
            assert dist_name not in packages
            packages[dist_name] = {'name':dist_name,'version':str(version),'filename':filename,
                'sha256':sha(data),'requires_python':python_spec,
                'requires_dist':meta.get_all('Requires-Dist', []),'tags':sorted(str(t) for t in tags),
                'provides_extra':sorted(canonicalize_name(x) for x in meta.get_all('Provides-Extra', [])),
                'archive_members':len(entries),'record_verified':True}

    environment = default_environment()
    assert environment['python_full_version'] == '3.14.9' and environment['sys_platform'] == 'win32'
    active = {}

    def require(req):
        name = canonicalize_name(req.name)
        assert req.url is None, str(req)
        assert name in packages, str(req)
        assert req.specifier.contains(packages[name]['version']), str(req)
        extras = {canonicalize_name(x) for x in req.extras}
        assert extras <= set(packages[name]['provides_extra']), str(req)
        changed = name not in active or not extras <= active.get(name, set())
        active.setdefault(name, set()).update(extras)
        return changed

    for value in ROOTS:
        assert require(Requirement(value))
    for _ in range(100):
        changed = False
        for name, extras in list(active.items()):
            for value in packages[name]['requires_dist']:
                req = Requirement(value)
                contexts = [{'extra':x, **environment} for x in {'', *extras}]
                # Explicitly supply each requested extra, including base requirements.
                if req.marker is None or any(req.marker.evaluate(context) for context in contexts):
                    changed = require(req) or changed
        if not changed:
            break
    else:
        raise AssertionError('Dependency closure did not converge')
    assert set(active) == set(packages), 'Unexpected or unreachable wheel'
    edges = []
    inactive_count = 0
    for name, extras in active.items():
        for value in packages[name]['requires_dist']:
            req = Requirement(value)
            applicable = req.marker is None or any(req.marker.evaluate({**environment,'extra':x}) for x in {'', *extras})
            if applicable:
                edges.append({'from':name,'requirement':value,'to':canonicalize_name(req.name),'satisfied':True})
            else:
                inactive_count += 1
    # Eight downloaded root JSON files independently corroborate these local wheel hashes.
    corroborated = []
    for name in ('fastapi','sqlalchemy','alembic','psycopg','psycopg-binary','uvicorn','httpx','pytest'):
        meta = json.loads((ROOT/f'.tools/downloads/t04-backend-metadata/{name}.json').read_bytes())
        package = packages[canonicalize_name(name)]
        matches = [v for v in meta['urls'] if v['filename'] == package['filename']]
        assert meta['info']['version'] == package['version'] and len(matches) == 1
        item = matches[0]
        assert not item.get('yanked', False) and item['digests']['sha256'] == package['sha256']
        assert item['url'].startswith('https://files.pythonhosted.org/')
        corroborated.append({'name':name,'version':package['version'],'url':item['url'],'sha256':package['sha256']})
    # Check all pinned inputs again; this unit has no authority to modify any of them.
    for relative, digest in pins.items():
        assert sha((ROOT/relative).read_bytes()) == digest
    return {'task_id':'T-04.15','attempt_id':'T-04.15-A01',
        'result':'OFFLINE_CANDIDATE_WHEEL_AUDIT_PASSED',
        'observed_at_utc':datetime.now(timezone.utc).isoformat(),
        'wheel_count':len(packages),'expanded_bytes':expanded_total,'environment':environment,
        'roots':ROOTS,'packages':sorted(packages.values(), key=lambda x:x['name']),
        'active_dependency_edges':edges,'inactive_requirement_count':inactive_count,
        'selected_extras':{k:sorted(v) for k,v in active.items() if v},
        'root_metadata_corroboration':corroborated,'input_fingerprints':approval['fingerprints'],
        'network_used':False,'candidate_packages_imported':False,'installed':False,
        'lock_generated':False,'runtime_compatibility_verified':False,'parent_verified':False,
        'limits':['Candidate archive integrity and declared dependency closure only; no dependency execution or compatibility smoke.',
                  'Eight root wheel hashes match user-supplied official-index JSON; remaining transitive source hashes have no separately fetched PyPI metadata corroboration.',
                  'Transitive provenance relies on user manual fixed-PyPI acquisition plus pinned local inventory; no independent network source verification claimed.',
                  'No backend lock/install/restore, PostgreSQL access, system change, download, update or upgrade.']}


if __name__ == '__main__':
    try:
        create(EV/'result.json', run())
        print('OFFLINE_CANDIDATE_WHEEL_AUDIT_PASSED; 30 wheels; no install/network/package execution')
    except Exception as exc:
        create(EV/'failure.json', {'task_id':'T-04.15','result':'FAILED_STOP_ASK_USER',
            'error_type':type(exc).__name__,'message':str(exc),'no_automatic_retry':True})
        print('AUDIT FAILED; preserve evidence and ask user before any fix/retry', file=sys.stderr)
        raise SystemExit(1)
