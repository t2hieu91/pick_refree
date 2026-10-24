"""Focused installed-package smoke; no database or network mutation."""
import asyncio
import importlib.metadata
import json
from io import StringIO

import alembic
import fastapi
import httpx
import psycopg
import sqlalchemy
import uvicorn
from alembic.migration import MigrationContext
from alembic.operations import Operations
from fastapi import FastAPI
from pydantic import BaseModel
from sqlalchemy.dialects import postgresql
from sqlalchemy.schema import CreateTable


class Probe(BaseModel):
    value: int


app = FastAPI()


@app.post('/probe', response_model=Probe)
def probe(body: Probe):
    return body


async def check():
    async with httpx.AsyncClient(transport=httpx.ASGITransport(app=app), base_url='http://test') as client:
        good = await client.post('/probe', json={'value': 42})
        bad = await client.post('/probe', json={'value': 'invalid'})
    assert good.status_code == 200 and good.json() == {'value':42}
    assert bad.status_code == 422


asyncio.run(check())
assert psycopg.pq.__impl__ == 'binary'
engine = sqlalchemy.create_engine('postgresql+psycopg://unused@127.0.0.1/unused')
assert engine.dialect.driver == 'psycopg'
table = sqlalchemy.Table('compatibility_probe', sqlalchemy.MetaData(), sqlalchemy.Column('id', sqlalchemy.Integer, primary_key=True))
assert 'CREATE TABLE' in str(CreateTable(table).compile(dialect=postgresql.dialect()))
buffer = StringIO()
context = MigrationContext.configure(dialect_name='postgresql', opts={'as_sql':True,'output_buffer':buffer})
Operations(context).create_table('alembic_probe', sqlalchemy.Column('id', sqlalchemy.Integer))
assert 'CREATE TABLE' in buffer.getvalue()
uvicorn.Config(app, host='127.0.0.1', port=0)
engine.dispose()
print(json.dumps({'result':'BACKEND_FOCUSED_SMOKE_PASSED',
    'versions':{n:importlib.metadata.version(n) for n in ('fastapi','sqlalchemy','alembic','psycopg','psycopg-binary','uvicorn','httpx','pytest')},
    'http_valid':200,'http_invalid':422,'psycopg_implementation':'binary',
    'postgresql_dialect_compiled':True,'alembic_sql_compiled':True,
    'database_connected':False,'network_used':False}))
