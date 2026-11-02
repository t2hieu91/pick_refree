"""Explicit, local PostgreSQL backup and isolated restore. Never switches apps."""
import argparse
import hashlib
import json
import os
import re
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path
from uuid import uuid4

from sqlalchemy import text

from pickle_referee.shared.persistence.database import DatabaseSettings, make_engine


FORMAT = 'PICKLE_BACKUP_V1'


def _write(path, document):
    with path.open('x', encoding='utf-8') as handle:
        json.dump(document, handle, ensure_ascii=False, indent=2)


def _hash(path):
    with path.open('rb') as handle:
        return hashlib.file_digest(handle, 'sha256').hexdigest()


def _pg(bin_dir, name, settings, *arguments, cwd=None):
    executable = Path(bin_dir).resolve() / (name + ('.exe' if os.name == 'nt' else ''))
    if not executable.is_file():
        raise ValueError('Required installed PostgreSQL tool is missing')
    env = os.environ.copy()
    # Never put credentials into command lines, manifests, or error output.
    env.pop('PGSERVICE', None)
    env.pop('PGSERVICEFILE', None)
    env.update(PGHOST=settings.url.host, PGPORT=str(settings.url.port),
               PGUSER=settings.url.username, PGDATABASE=settings.expected_database,
               PGPASSWORD=settings.url.password or '', PGCONNECT_TIMEOUT='5',
               PGOPTIONS='-c timezone=UTC')
    result = subprocess.run([str(executable), *map(str, arguments)], env=env,
                            cwd=cwd, capture_output=True, check=False)
    if result.returncode:
        raise RuntimeError(f'{name} failed (exit {result.returncode}); target is not verified')
    return result.stdout.decode('utf-8', errors='replace')


def inventory(db):
    """Content digests, not row contents or credentials; same snapshot as dump."""
    result = {}
    tables = db.execute(text("SELECT tablename FROM pg_tables WHERE schemaname='public' ORDER BY tablename")).scalars()
    for table in tables:
        # Names originate in pg_catalog; quote them as SQL identifiers.
        quoted = db.dialect.identifier_preparer.quote(table)
        count, digest = 0, hashlib.sha256()
        rows = db.execution_options(stream_results=True).execute(text(
            f'SELECT md5(row_to_json(t)::text) AS fingerprint FROM public.{quoted} t ORDER BY fingerprint'))
        for row in rows:
            count += 1
            digest.update(row[0].encode('ascii'))
        result[table] = dict(count=count, sha256=digest.hexdigest())
    return result


def backup(settings, bin_dir, output):
    root = Path(output).resolve()
    for parent in (root, *root.parents):
        if (parent / '.git').exists() and (not root.is_relative_to(parent / '.tools')):
            raise ValueError('Database archives must stay outside Git or in the ignored .tools directory')
    # Parent is explicitly selected; backups are never overwritten or pruned.
    root.mkdir(parents=True, exist_ok=True)
    destination = root / ('backup-' + str(uuid4()))
    destination.mkdir()
    engine = make_engine(settings)
    try:
        with engine.connect().execution_options(isolation_level='REPEATABLE READ') as db, db.begin():
            db.execute(text('SET TRANSACTION READ ONLY'))
            if db.execute(text('SELECT current_database()')).scalar_one() != settings.expected_database:
                raise ValueError('Selected database differs from explicit target')
            snapshot = db.execute(text('SELECT pg_export_snapshot()')).scalar_one()
            major = int(db.execute(text('SHOW server_version_num')).scalar_one()) // 10000
            version = _pg(bin_dir, 'pg_dump', settings, '--version').strip()
            if not re.search(rf'\b{major}\.', version):
                raise ValueError('Installed pg_dump major must match database')
            schema = list(db.execute(text('SELECT version_num FROM alembic_version')).scalars())
            generation = str(db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one())
            archive = destination / 'database.dump.partial'
            _pg(bin_dir, 'pg_dump', settings, '--no-password', '--format=custom',
                '--no-owner', '--no-acl', '--snapshot=' + snapshot, '--file=' + archive.name, cwd=destination)
            _pg(bin_dir, 'pg_restore', settings, '--list', archive.name, cwd=destination)
            contents = inventory(db)
            archive.rename(destination / 'database.dump')
            archive = destination / 'database.dump'
            document = dict(format=FORMAT, backup_id=destination.name, created_at=datetime.now(timezone.utc).isoformat(),
                            source_database=settings.expected_database, app_env=settings.app_env,
                            postgres_major=major, pg_dump=version, schema=schema, recovery_generation=generation,
                            archive='database.dump', archive_sha256=_hash(archive), inventory=contents)
            _write(destination / 'manifest.json', document)
        return destination
    finally:
        engine.dispose()


def restore(settings, bin_dir, directory, expected_hash, trusted):
    if not trusted:
        raise ValueError('Explicit trusted-archive confirmation is required; dumps can execute SQL')
    prefix={'test':'pick_refree_test_restore_','local_event':'pick_refree_event_restore_'}.get(settings.app_env)
    if not prefix or not re.fullmatch(re.escape(prefix)+r'[a-zA-Z0-9_]+', settings.expected_database):
        raise ValueError('Restore requires a new explicit test_restore or event_restore database')
    root = Path(directory).resolve()
    manifest = json.loads((root / 'manifest.json').read_text(encoding='utf-8'))
    archive = root / 'database.dump'
    if archive.is_symlink() or manifest.get('format') != FORMAT or manifest.get('archive') != archive.name:
        raise ValueError('Invalid backup bundle')
    if not re.fullmatch('[0-9a-f]{64}', expected_hash) or _hash(archive) != expected_hash or manifest['archive_sha256'] != expected_hash:
        raise ValueError('Archive checksum differs; no database was created')
    if settings.expected_database == manifest['source_database']:
        raise ValueError('Restore target must differ from source')
    # Use the maintenance DB only for existence/version checks; never create/drop it.
    admin_url = settings.url.set(database='postgres')
    from sqlalchemy import create_engine
    control = create_engine(admin_url, hide_parameters=True, connect_args={'connect_timeout': 5})
    try:
        with control.connect().execution_options(isolation_level='AUTOCOMMIT') as db:
            if db.execute(text('SELECT 1 FROM pg_database WHERE datname=:name'), {'name': settings.expected_database}).first():
                raise ValueError('Restore target already exists; nothing was changed')
            major = int(db.execute(text('SHOW server_version_num')).scalar_one()) // 10000
            if major != manifest['postgres_major']:
                raise ValueError('Restore server major differs from backup')
        _pg(bin_dir, 'pg_restore', settings, '--list', archive.name, cwd=root)
        _pg(bin_dir, 'createdb', settings, '--no-password', '--maintenance-db=postgres', '--template=template0',
            '--encoding=UTF8', settings.expected_database)
        _pg(bin_dir, 'pg_restore', settings, '--no-password', '--dbname=' + settings.expected_database,
            '--no-owner', '--no-acl', '--exit-on-error', '--single-transaction', archive.name, cwd=root)
        engine = make_engine(settings)
        try:
            with engine.connect().execution_options(isolation_level='REPEATABLE READ') as db, db.begin():
                db.execute(text('SET TRANSACTION READ ONLY'))
                actual = inventory(db)
                if actual != manifest['inventory']:
                    raise ValueError('Restored inventory differs; target remains isolated/unverified')
                if list(db.execute(text('SELECT version_num FROM alembic_version')).scalars()) != manifest['schema']:
                    raise ValueError('Restored schema differs')
            # Only this newly created target is upgraded. All pre-upgrade rows
            # were checked against the exported snapshot before recovery changes.
            from alembic.config import Config
            from alembic import command
            config = Config()
            config.set_main_option('script_location', str(Path(__file__).resolve().parents[2] / 'migrations'))
            command.upgrade(config, 'head')
            from pickle_referee.recovery import begin_restore
            generation = begin_restore(engine, manifest)
            return dict(database=settings.expected_database, backup_id=manifest['backup_id'],
                        archive_sha256=expected_hash, verified=True, operational=False,
                        recovery_generation=generation,
                        next_step='All restored matches held; old sessions/grants revoked. Keep isolated until scoped Admin recovery review')
        finally:
            engine.dispose()
    finally:
        control.dispose()


def main():
    # PowerShell/native redirection can otherwise select a legacy codepage and
    # turn a successful Unicode-path backup into an output-encoding failure.
    sys.stdout.reconfigure(encoding='utf-8')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('operation', choices=('backup', 'restore'))
    parser.add_argument('--pg-bin', required=True)
    parser.add_argument('--directory', required=True)
    parser.add_argument('--archive-sha256')
    parser.add_argument('--trusted-archive', action='store_true')
    args = parser.parse_args()
    try:
        settings = DatabaseSettings.from_environment()
        if args.operation == 'backup':
            print('Backup bundle:', backup(settings, args.pg_bin, args.directory))
        else:
            print(json.dumps(restore(settings, args.pg_bin, args.directory, args.archive_sha256 or '', args.trusted_archive)))
    except Exception as error:
        # Driver/subprocess errors may contain private connection details.
        print('Operation failed:', type(error).__name__, '(no live database was switched; preserve partial outputs)')
        raise SystemExit(1) from None


if __name__ == '__main__':
    main()
