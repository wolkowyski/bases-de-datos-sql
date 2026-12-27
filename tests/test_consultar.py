"""Tests for the console tool (consultar.py)."""
import consultar
import motor


def test_count_rows_uses_singular_for_one_row():
    assert consultar.count_rows(1) == "1 fila"
    assert consultar.count_rows(0) == "0 filas"
    assert consultar.count_rows(4) == "4 filas"


def test_lists_every_exercise(capsys):
    assert consultar.main([]) == 0
    lines = capsys.readouterr().out.splitlines()
    assert [line.split()[0] for line in lines] == motor.query_keys()


def test_the_list_fits_in_a_narrow_terminal(capsys, monkeypatch):
    monkeypatch.setenv("COLUMNS", "60")
    consultar.main([])
    lines = capsys.readouterr().out.splitlines()
    assert len(lines) == len(motor.query_keys())
    assert max(map(len, lines)) < 60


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
