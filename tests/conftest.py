"""Database fixtures.

Every test runs on SQLite. If the PG_DSN environment variable is set (CI does
it), the same tests also run on PostgreSQL, each domain in its own schema.
"""
import os

import pytest

import motor

PG_DSN = os.environ.get("PG_DSN")
ENGINES = ["sqlite"] + (["postgres"] if PG_DSN else [])


class SQLiteDB:
    def __init__(self):
        self.conns = {d: motor.sqlite_connection(d) for d in motor.DOMAINS}

    def run(self, domain, sql):
        return motor.run(self.conns[domain], sql)

    def close(self):
        for c in self.conns.values():
            c.close()


class PostgresDB:
    def __init__(self, dsn):
        import psycopg

        self.conn = psycopg.connect(dsn, autocommit=True)
        for domain in motor.DOMAINS:
            self.conn.execute(f"DROP SCHEMA IF EXISTS {domain} CASCADE")
            self.conn.execute(f"CREATE SCHEMA {domain}")
            self.conn.execute(f"SET search_path TO {domain}")
            self.conn.execute(motor.setup_script(domain))

    def run(self, domain, sql):
        self.conn.execute(f"SET search_path TO {domain}")
        return motor.run(self.conn, sql)

    def close(self):
        self.conn.close()


@pytest.fixture(scope="session", params=ENGINES)
def db(request):
    database = SQLiteDB() if request.param == "sqlite" else PostgresDB(PG_DSN)
    yield database
    database.close()
