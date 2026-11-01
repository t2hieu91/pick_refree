"""Stable, prebuilt local-event entrypoint. No install, migration or seeding."""
import argparse
import hashlib
import ipaddress
import json
import logging
import os
import sys
from importlib import metadata
from pathlib import Path

import uvicorn
from fastapi.responses import JSONResponse
from sqlalchemy import text
from sqlalchemy.exc import SQLAlchemyError
from starlette.staticfiles import StaticFiles

from pickle_referee.bootstrap import create_app
from pickle_referee.modules.auth.api import AuthTransport
from pickle_referee.shared.persistence.database import DatabaseSettings, make_engine, DatabaseConfigurationError


def build_manifest(root: Path, build_id: str, transport: str):
    from alembic.script import ScriptDirectory
    root=root.resolve()
    packages={d.metadata['Name']:d.version for d in metadata.distributions() if d.metadata['Name']}
    files={}
    for folder in ('backend','web','android'):
        for path in sorted((root/folder).rglob('*')):
            if path.is_file():
                if not path.resolve().is_relative_to(root):raise ValueError('Artifact file escapes its root')
                files[path.relative_to(root).as_posix()]=hashlib.sha256(path.read_bytes()).hexdigest()
    if transport not in ('http','https'):raise ValueError('Invalid event transport profile')
    document={'format':'PICKLE_LOCAL_EVENT_V1','build_id':build_id,'transport_profile':transport,'python':sys.version.split()[0],
        'packages':packages,'schema_revision':ScriptDirectory(str(root/'backend/migrations')).get_current_head(),
        'android_included':(root/'android/local-event.apk').is_file(),'files':files}
    destination=root/'build-manifest.json'
    with destination.open('x',encoding='utf-8') as output:json.dump(document,output,ensure_ascii=False,indent=2)


def verify_build(root: Path) -> dict:
    manifest=json.loads((root/'build-manifest.json').read_text(encoding='utf-8-sig'))
    if manifest.get('format')!='PICKLE_LOCAL_EVENT_V1' or not manifest.get('files'):
        raise ValueError('Invalid local-event build manifest')
    if manifest['python']!=sys.version.split()[0] or any(metadata.version(name)!=version for name,version in manifest['packages'].items()):
        raise ValueError('Prepared Python runtime/packages differ from the build')
    for name, expected in manifest['files'].items():
        path=(root/name).resolve()
        if not path.is_relative_to(root) or not path.is_file():
            raise ValueError('Build artifact is missing or outside its root')
        if hashlib.sha256(path.read_bytes()).hexdigest()!=expected:
            raise ValueError('Build artifact checksum differs')
    actual={p.relative_to(root).as_posix() for folder in ('backend','web','android') for p in (root/folder).rglob('*') if p.is_file()}
    if actual!=set(manifest['files']):raise ValueError('Unexpected files were added to the immutable artifact')
    if not (root/'web/index.html').is_file():
        raise ValueError('Built Web index is missing')
    return manifest


def event_app(root: Path, instance_id: str):
    root=root.resolve();manifest=verify_build(root)
    settings=DatabaseSettings.from_environment()
    if settings.app_env!='local_event':
        raise DatabaseConfigurationError('Event runtime requires the local_event database namespace')
    AuthTransport.from_environment()
    engine=make_engine(settings)
    app=create_app()

    @app.get('/ready',include_in_schema=False)
    def ready():
        checks={'build':False,'database':False,'schema':False}
        try:
            verify_build(root);checks['build']=True
            with engine.connect() as connection:
                connection.execute(text('SET TRANSACTION READ ONLY'))
                selected=connection.execute(text('SELECT current_database()')).scalar_one()
                checks['database']=selected==settings.expected_database
                revisions=tuple(connection.execute(text('SELECT version_num FROM alembic_version')).scalars())
                checks['schema']=revisions==(manifest['schema_revision'],)
        except (OSError,ValueError,KeyError,SQLAlchemyError) as error:
            logging.getLogger('uvicorn.error').error('Local-event readiness failed: %s',type(error).__name__)
        success=all(checks.values())
        return JSONResponse(status_code=200 if success else 503,headers={'Cache-Control':'no-store'},content={
            'status':'ready' if success else 'not_ready','service':'backend','build_id':manifest['build_id'],
            'instance_id':instance_id,'pid':os.getpid(),'checks':checks})

    app.mount('/',StaticFiles(directory=str(root/'web'),html=True),name='built-web-admin')
    return app


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--artifact',required=True,type=Path)
    parser.add_argument('--bind',required=True)
    parser.add_argument('--port',required=True,type=int)
    parser.add_argument('--instance-id',required=True)
    parser.add_argument('--allow-lan',action='store_true')
    options=parser.parse_args()
    address=ipaddress.ip_address(options.bind)
    private=address.version==4 and any(address in ipaddress.ip_network(net) for net in ('10.0.0.0/8','172.16.0.0/12','192.168.0.0/16'))
    if not (address.is_loopback or (private and options.allow_lan)) or not 1<=options.port<=65535:
        parser.error('Select loopback or explicitly allowed private LAN interface and port')
    cert=os.environ.get('TLS_CERT_FILE');key=os.environ.get('TLS_KEY_FILE')
    transport=AuthTransport.from_environment()
    if transport.secure_cookie and not (cert and key):
        parser.error('HTTPS event profile requires TLS_CERT_FILE and TLS_KEY_FILE')
    if not transport.secure_cookie and (cert or key):
        parser.error('TLS files and the selected HTTP auth profile disagree')
    app=event_app(options.artifact,options.instance_id)
    uvicorn.run(app,host=options.bind,port=options.port,workers=1,reload=False,ws='wsproto',access_log=False,
        proxy_headers=False,ssl_certfile=cert,ssl_keyfile=key,ssl_keyfile_password=os.environ.get('TLS_KEY_PASSWORD'))


if __name__=='__main__':
    main()
