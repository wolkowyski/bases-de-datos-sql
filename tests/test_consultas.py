"""Runs every query of sql/*/consultas and compares it with tests/esperado.py."""
from collections import Counter

import pytest

import motor
from esperado import ESPERADO


def as_bag(rows):
    return Counter(tuple(motor.normalize(v) for v in row) for row in rows)


def test_every_exercise_has_an_expected_result():
    assert set(motor.query_keys()) == set(ESPERADO)


@pytest.mark.parametrize("key", motor.query_keys())
def test_query(db, key):
    domain = key.split("/")[0]
    _, rows = db.run(domain, motor.query_path(key).read_text(encoding="utf-8"))
    assert as_bag(rows) == as_bag(ESPERADO[key])


@pytest.mark.parametrize("key", motor.query_keys())
def test_query_states_its_exercise(key):
    assert motor.statement(key), f"{key} has no exercise text in its header"
