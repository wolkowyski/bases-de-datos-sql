"""The same queries with a few more rows, chosen so that one wrong operator
changes the answer: >= instead of >, a missing DISTINCT, a JOIN instead of a
LEFT JOIN.
"""
from contextlib import closing

import pytest

import motor
from algebra import SOLUTIONS
from esperado import ESPERADO
from test_consultas import as_bag, query

SAME = "same as with the sample data"

CASES = [
    # ------------------------------------------------------------ proveedores
    ("proveedores/01", "two suppliers with the same name are one name",
     "INSERT INTO Proveedores VALUES (6, 'Big Red Tool', 'Ñandú 8'); INSERT INTO Catalog VALUES (6, 1, 9)", SAME),
    ("proveedores/08", "two parts of other colors do not make up for the red ones",
     "INSERT INTO Proveedores VALUES (6, 'Azules', 'Calle 1'); INSERT INTO Catalog VALUES (6, 5, 9), (6, 6, 9)", SAME),
    ("proveedores/11", "another supplier charges more, and another one the same",
     "INSERT INTO Catalog VALUES (3, 4, 999), (5, 7, 300)", SAME),
    ("proveedores/11", "a second Yosemite Sham sells the same part at a higher price",
     "INSERT INTO Proveedores VALUES (6, 'Yosemite Sham', 'Calle 2'); INSERT INTO Catalog VALUES (6, 2, 310)", [(2,)]),
    ("proveedores/11", "a second Yosemite Sham sells the same part at the same price",
     "INSERT INTO Proveedores VALUES (6, 'Yosemite Sham', 'Calle 2'); INSERT INTO Catalog VALUES (6, 2, 300)", SAME),
    ("proveedores/12", "a new supplier with nothing to sell leaves no part",
     "INSERT INTO Proveedores VALUES (6, 'Vacío', 'Calle 3')", []),
    # ----------------------------------------------------------------- vuelos
    ("vuelos/a", "a name that has Boeing but does not start with it",
     "INSERT INTO Avión VALUES (7, 'Simulador Boeing', 9000); INSERT INTO Certificados VALUES (3, 7)", SAME),
    ("vuelos/b", "a name that has Boeing but does not start with it",
     "INSERT INTO Avión VALUES (7, 'Simulador Boeing', 9000); INSERT INTO Certificados VALUES (3, 7)", SAME),
    ("vuelos/c", "the range is exactly the distance",
     "INSERT INTO Avión VALUES (7, 'Justo', 6000)", [(2,), (3,), (6,), (7,)]),
    ("vuelos/c", "two flights on the route, and a short one from Bonn to another city",
     """INSERT INTO Vuelos VALUES (107, 'Bonn', 'Madras', 6050, '10:00', '19:00'),
                                  (108, 'Bonn', 'París', 400, '10:00', '11:00')""", SAME),
    ("vuelos/d", "a pilot who earns exactly 100,000 does not count",
     "INSERT INTO Empleados VALUES (7, 'Gina', 100000); INSERT INTO Certificados VALUES (7, 5)", SAME),
    ("vuelos/d", "the range is exactly the distance",
     "INSERT INTO Vuelos VALUES (107, 'Salta', 'Quito', 6100, '10:00', '19:00')",
     [(101,), (103,), (104,), (106,), (107,)]),
    ("vuelos/d", "the aircraft of another pilot does not help",
     "INSERT INTO Certificados VALUES (3, 6)", SAME),
    ("vuelos/e", "a range of exactly 3,000 is not enough",
     "INSERT INTO Avión VALUES (7, 'Justo', 3000); INSERT INTO Certificados VALUES (6, 7)", SAME),
    ("vuelos/e", "a name that has Boeing but does not start with it",
     "INSERT INTO Avión VALUES (7, 'Simulador Boeing', 9000); INSERT INTO Certificados VALUES (3, 7)", SAME),
    ("vuelos/f", "everybody earns the same", "UPDATE Empleados SET salary = 1", [(1,), (2,), (3,), (4,), (5,), (6,)]),
    ("vuelos/g", "everybody earns the same, so there is no second salary", "UPDATE Empleados SET salary = 1", []),
    ("vuelos/h", "two pilots tie", "INSERT INTO Certificados VALUES (2, 1)", [(1,), (2,)]),
    ("vuelos/h", "nobody is certified", "DELETE FROM Certificados", []),
    ("vuelos/j", "without employees the sum is NULL", "DELETE FROM Certificados; DELETE FROM Empleados", [(None,)]),
    # ------------------------------------------------------------ universidad
    ("universidad/a", "a junior enrolled only with another teacher",
     """INSERT INTO Student VALUES (10, 'Íñigo Ñu', 'Civil', 'JR', 21);
        INSERT INTO Inscripto VALUES (10, 'Analisis Numerico')""", SAME),
    ("universidad/b", "exactly five students are not more than five",
     "INSERT INTO Inscripto VALUES (2, 'Algoritmos'), (8, 'Algoritmos')", SAME),
    ("universidad/b", "a class that meets both conditions appears once",
     """INSERT INTO Inscripto VALUES (1, 'Analisis Numerico'), (2, 'Analisis Numerico'), (4, 'Analisis Numerico'),
                                     (5, 'Analisis Numerico'), (6, 'Analisis Numerico')""", SAME),
    ("universidad/d", "a new room that I. Teach does not use",
     "INSERT INTO Class VALUES ('Óptica', 'TT 8', 'R1', 4)", []),
    ("universidad/e", "exactly five enrollments are not less than five",
     "INSERT INTO Inscripto VALUES (2, 'Fisica I'), (3, 'Fisica I'), (5, 'Fisica I')", [("R. Lopez",), ("S. Paz",)]),
    ("universidad/e", "a student in two classes of the same teacher counts twice",
     """INSERT INTO Class VALUES ('Algebra', 'TT 8', 'R20', 3);
        INSERT INTO Inscripto VALUES (1, 'Analisis Numerico'), (2, 'Analisis Numerico'),
                                     (1, 'Algebra'), (3, 'Algebra')""",
     [("M. Gomez",), ("S. Paz",)]),
    ("universidad/i", "nobody is enrolled", "DELETE FROM Inscripto", []),
    # ---------------------------------------------------------------- empresa
    ("empresa/b", "a budget of exactly 1,000,000 is not more than that",
     "INSERT INTO Dept VALUES (6, 'Legales', 1000000, 3)", SAME),
    ("empresa/c", "two managers tie", "INSERT INTO Dept VALUES (6, 'Legales', 300000, 2)", [("Laura",), ("Martin",)]),
    ("empresa/d", "budgets that add up to exactly 5,000,000",
     "INSERT INTO Dept VALUES (6, 'Legales', 3500000, 5)", SAME),
    ("empresa/f", "the smallest budget is exactly 1,000,000",
     "INSERT INTO Dept VALUES (6, 'Legales', 1000000, 3)", SAME),
    ("empresa/f", "the smallest budget is exactly 5,000,000",
     "INSERT INTO Dept VALUES (6, 'Legales', 5000000, 3)", SAME),
    ("empresa/f", "one department under 5,000,000 is enough",
     "INSERT INTO Dept VALUES (6, 'Legales', 2000000, 3), (7, 'Prensa', 6000000, 3)",
     [("Laura",), ("Paula",), ("Nora",)]),
    ("empresa/f", "one department under 1,000,000 rules the manager out",
     "INSERT INTO Dept VALUES (6, 'Legales', 800000, 3), (7, 'Prensa', 2000000, 3)", SAME),
    # ----------------------------------------------------------------- musica
    ("musica/01", "an M that is not the first letter",
     "INSERT INTO Cancion VALUES (12, 'La Marea', 1, 'Folklore', 200, NULL, 'X')", SAME),
    ("musica/02", "nobody played anything", "DELETE FROM Reproduccion", [(0,)]),
    ("musica/04", "a tie in the third place is decided by the title",
     """INSERT INTO Reproduccion VALUES (18, 1, 11, '2025-08-01 10:00:00', NULL, 1),
                                        (19, 1, 11, '2025-08-01 11:00:00', NULL, 1),
                                        (20, 1, 11, '2025-08-01 12:00:00', NULL, 1)""",
     [("Madrugada", 4), ("Marea", 4), ("Barro", 3)]),
    ("musica/08", "every song has the same length", "UPDATE Cancion SET duracion_seg = 200", []),
    ("musica/10", "exactly the average is not more than it",
     "DELETE FROM Usuario WHERE id_usuario > 2; DELETE FROM Reproduccion WHERE id_reproduccion IN (3, 14)", []),
    ("musica/10", "two users with the same name are not added up",
     """UPDATE Usuario SET nombre = 'Darío' WHERE id_usuario = 5;
        INSERT INTO Reproduccion VALUES (18, 5, 1, '2025-08-01 10:00:00', NULL, 1)""",
     SAME),
    # ----------------------------------------------------------------- futbol
    ("futbol/01", "he left after ten years, so it is not his current team",
     "INSERT INTO Dirigio VALUES ('Juárez', 2, 1985, 10)", SAME),
    ("futbol/01", "he has been coaching two teams since then",
     "INSERT INTO Dirigio VALUES ('Luna', 1, 2010, NULL)", SAME),
    ("futbol/02", "two long stays in Deportivo Cali", "INSERT INTO JugoEn VALUES (1, 2, 1999, 5)", SAME),
    ("futbol/02", "a long stay in another team of the same city",
     "INSERT INTO JugoEn VALUES (2, 7, 1999, 8)", SAME),
    ("futbol/02", "exactly four years in the current team",
     "INSERT INTO JugoEn VALUES (1, 6, 2015, NULL)", SAME),
    ("futbol/03", "a team whose only coach never went to Bogotá",
     """INSERT INTO Equipo VALUES (7, 'Pasto', 'Volcán'); INSERT INTO Entrenador VALUES ('Mora', '1', 'x');
        INSERT INTO Dirigio VALUES ('Mora', 7, 2010, 3); INSERT INTO JugoEn VALUES (7, 6, 2010, 3)""", SAME),
    ("futbol/04", "two players are the oldest", "UPDATE Jugador SET edad = 38 WHERE noJugador = 4",
     [("Ibarra",), ("Juárez",), ("Luna",)]),
    ("futbol/05", "another player with the same name does not add his teams",
     "UPDATE Jugador SET nombre = 'Gómez' WHERE noJugador = 4", SAME),
    ("futbol/06", "he played for América and also for another team",
     "INSERT INTO JugoEn VALUES (2, 6, 2001, 1), (3, 6, 2002, 1)",
     [("Benítez",), ("Cardozo",), ("Escobar",), ("Gómez",)]),
    ("futbol/07", "a new team where nobody was", "INSERT INTO Equipo VALUES (7, 'Pasto', 'Volcán')", []),
    ("futbol/07", "a player and a coach with the same name, both in every team",
     "UPDATE Jugador SET nombre = 'Ibarra' WHERE noJugador = 1", [("Ibarra",)]),
    ("futbol/08", "one more season takes him over ten", "INSERT INTO Dirigio VALUES ('Juárez', 1, 2015, 1)",
     [("Ibarra", 7), ("Juárez", 7), ("Krause", 11)]),
    ("futbol/09", "a new team in Costa Sur", "INSERT INTO Equipo VALUES (7, 'Costa Sur', 'Faro')", []),
    ("futbol/10", "a club without players has the fewest",
     "INSERT INTO Equipo VALUES (7, 'Pasto', 'Volcán')", [("Volcán", 0)]),
    # ------------------------------------------------------------ facturacion
    ("facturacion/01", "two invoices for the same customer",
     "INSERT INTO Facturas VALUES (50, '2020-01-01', 1, 2, 11, 0)", SAME),
    ("facturacion/02", "a town with a customer and no seller",
     "INSERT INTO Pueblos VALUES (5, 'Quitilipi', 1); INSERT INTO Clientes VALUES (5, 'Kiosco', 'x', 'x', 5)", SAME),
    ("facturacion/03", "a tenth sale of the hinge, on the last day",
     "INSERT INTO Lineas_fac VALUES (34, 2, 1, 2, 900, 0)",
     [(1, "Candado"), (2, "Bisagra")]),
    ("facturacion/03", "ten sales, but one is from August",
     """INSERT INTO Facturas VALUES (50, '2020-08-01', 1, 2, 21, 0);
        INSERT INTO Lineas_fac VALUES (50, 1, 1, 2, 900, 0)""", SAME),
    ("facturacion/04", "the sale of December makes the twelve",
     "INSERT INTO Facturas VALUES (50, '2019-12-31', 1, 3, 21, 0)",
     [("Hugo",), ("Inés",)]),
    ("facturacion/04", "two sales in the same month",
     "INSERT INTO Facturas VALUES (50, '2019-01-20', 1, 2, 21, 0)", SAME),
    ("facturacion/05", "no discounts at all", "UPDATE Lineas_fac SET dto = 0", []),
    ("facturacion/06", "there are no invoices", "DELETE FROM Facturas", [(None,)]),
    ("facturacion/08", "a new town in Chaco without sellers", "INSERT INTO Pueblos VALUES (5, 'Quitilipi', 1)", []),
    ("facturacion/08", "a new town in Misiones changes nothing", "INSERT INTO Pueblos VALUES (5, 'Eldorado', 3)", SAME),
    # ------------------------------------------------------------------- rrhh
    ("rrhh/a", "she worked in Innovación Productiva and never in I+D",
     "INSERT INTO TrabajanEn VALUES (3, 2, '2008-01-01', '2009-12-31')", SAME),
    ("rrhh/b", "large budgets without a manager",
     "UPDATE Departamentos SET presupuesto = 20000000 WHERE idadm IS NULL", SAME),
    ("rrhh/c", "departments without a manager are not one large manager",
     "INSERT INTO Departamentos VALUES (9, 'Obras', 90000000, NULL)", SAME),
    ("rrhh/d", "a total of exactly 15 million", "INSERT INTO Departamentos VALUES (9, 'Obras', 5000000, 4)", SAME),
    ("rrhh/e", "a new department where nobody worked", "INSERT INTO Departamentos VALUES (9, 'Obras', 1, NULL)", []),
    ("rrhh/f", "a budget of exactly 15 million is not under it",
     "INSERT INTO Departamentos VALUES (9, 'Obras', 15000000, 5)", SAME),
    ("rrhh/f", "one budget under 15 million is enough, the other one can be larger",
     "INSERT INTO Departamentos VALUES (9, 'Obras', 20000000, 1)", SAME),
    ("rrhh/g", "he started twice in Ventas in the same months",
     "INSERT INTO TrabajanEn VALUES (2, 3, '2020-02-01', '2020-03-01')", SAME),
    ("rrhh/h", "two departments with the same name are not one",
     "INSERT INTO Departamentos VALUES (9, 'Archivo', 3000000, NULL)",
     [("Archivo", 3000000, 600000), ("Archivo", 3000000, None), ("Museo", 1000000, None)]),
]


@pytest.mark.parametrize("key, extra, rows", [pytest.param(k, e, r, id=f"{k}: {why}") for k, why, e, r in CASES])
def test_edge_case(db, key, extra, rows):
    expected = as_bag(ESPERADO[key] if rows is SAME else rows)
    assert as_bag(db.run(key.split("/")[0], query(key), extra)) == expected
    if key in SOLUTIONS:
        with closing(motor.sqlite_connection(key.split("/")[0])) as conn:
            conn.executescript(extra)
            assert set(map(motor.normalize, SOLUTIONS[key](motor.relations(conn)).rows)) == set(expected)


def test_dividing_by_an_empty_set(db):
    """With no red part, "every red part" is true for any supplier. Counting
    finds nobody, the algebra finds those who sell something and the double
    negation, everybody. docs/unidad-4-algebra-relacional.md explains it."""
    extra = "UPDATE Parts SET color = 'azul'; INSERT INTO Proveedores VALUES (6, 'Vacío', 'Calle 3')"
    counting = motor.split_query("proveedores/06")[1]
    negation = """SELECT p.sid FROM Proveedores p WHERE NOT EXISTS (
        SELECT pt.pid FROM Parts pt WHERE pt.color = 'roja'
        EXCEPT SELECT c.pid FROM Catalog c WHERE c.sid = p.sid)"""
    assert as_bag(db.run("proveedores", counting, extra)) == as_bag([])
    assert as_bag(db.run("proveedores", negation, extra)) == as_bag([(1,), (2,), (3,), (4,), (5,), (6,)])
    with closing(motor.sqlite_connection("proveedores")) as conn:
        conn.executescript(extra)
        assert SOLUTIONS["proveedores/06"](motor.relations(conn)).rows == {(1,), (2,), (3,), (4,), (5,)}
