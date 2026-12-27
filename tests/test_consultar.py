"""Tests for the console tool (consultar.py)."""
import pytest

import consultar
import motor


def test_count_rows_uses_singular_for_one_row():
    assert consultar.count_rows(1) == "1 fila"
    assert consultar.count_rows(0) == "0 filas"
    assert consultar.count_rows(4) == "4 filas"


@pytest.mark.parametrize("columns", [60, 1000])
def test_lists_every_exercise_with_its_whole_statement(capsys, monkeypatch, columns):
    monkeypatch.setenv("COLUMNS", str(columns))
    assert consultar.main([]) == 0
    out = capsys.readouterr().out
    assert max(map(len, out.splitlines())) < columns
    assert out.split() == " ".join(f"{key} {motor.statement(key)}" for key in motor.query_keys()).split()


def test_shows_statement_result_and_algebra(capsys):
    assert consultar.main(["proveedores/05"]) == 0
    out = capsys.readouterr().out
    assert "== proveedores/05" in out
    assert "(1 fila)" in out
    assert "Álgebra relacional (unidad 4): 1 fila, igual que SQL" in out


def test_shows_every_exercise_of_a_schema(capsys):
    assert consultar.main(["empresa"]) == 0
    out = capsys.readouterr().out
    assert out.count("== empresa/") == len([k for k in motor.query_keys() if k.startswith("empresa/")])
    assert "DISTINTO de SQL" not in out


def test_unknown_exercise_fails(capsys):
    assert consultar.main(["vuelos/z"]) == 1
    assert "No existe el ejercicio 'vuelos/z'" in capsys.readouterr().err
