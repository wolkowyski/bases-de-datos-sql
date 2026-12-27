"""Database fixtures.

Every test runs on SQLite. If the PG_DSN environment variable is set (CI does
it), the same tests also run on PostgreSQL, each domain in its own schema.
"""
import os
import sqlite3
from contextlib import closing

import pytest

import motor

PG_DSN = os.environ.get("PG_DSN")
ENGINES = ["sqlite"] + (["postgres"] if PG_DSN else [])


class SQLiteDB:
    IntegrityError = sqlite3.IntegrityError

    def model(self, name, script, sql):
        """Creates the tables of sql/modelos/<name>.sql, runs `script` and then `sql`."""
        with closing(sqlite3.connect(":memory:")) as conn:
            conn.execute("PRAGMA foreign_keys = ON")
            conn.executescript(motor.model_script(name) + script)
            cur = conn.execute(sql)
            return cur.fetchall() if cur.description else None

    def run(self, domain, sql, extra=""):
        """Rows of `sql` on the sample data, after the statements in `extra`."""
        with closing(motor.sqlite_connection(domain)) as conn:
            conn.executescript(extra)
            return motor.run(conn, sql)[1]

    def close(self):
        pass


class PostgresDB:
    def __init__(self, dsn):
        import psycopg

        self.IntegrityError = psycopg.IntegrityError
        self.conn = psycopg.connect(dsn, autocommit=True)
        for domain in motor.DOMAINS:
            self.conn.execute(f"DROP SCHEMA IF EXISTS {domain} CASCADE")
            self.conn.execute(f"CREATE SCHEMA {domain}")
            self.conn.execute(f"SET search_path TO {domain}")
            self.conn.execute(motor.setup_script(domain))

    def model(self, name, script, sql):
        with self.conn.transaction(force_rollback=True):
            self.conn.execute(f"CREATE SCHEMA modelo; SET LOCAL search_path TO modelo; {motor.model_script(name)}")
            if script:
                self.conn.execute(script)
            cur = self.conn.execute(sql)
            return cur.fetchall() if cur.description else None

    def run(self, domain, sql, extra=""):
        with self.conn.transaction(force_rollback=True):
            self.conn.execute(f"SET LOCAL search_path TO {domain}; {extra}")
            return motor.run(self.conn, sql)[1]

    def close(self):
        self.conn.close()


@pytest.fixture(scope="session", params=ENGINES)
def db(request):
    database = SQLiteDB() if request.param == "sqlite" else PostgresDB(PG_DSN)
    yield database
    database.close()
