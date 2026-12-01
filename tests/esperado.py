"""Expected result of every exercise on the sample data in sql/*/datos.sql.

These were worked out by hand from the data, independently of the queries.
Each result is a list of rows; order does not matter, but repeated rows do
(a query that returns the same row twice fails).
"""

ESPERADO = {
    # ------------------------------------------------------------ proveedores
    "proveedores/01": [("Yosemite Sham",), ("Big Red Tool",), ("Perfunctory Parts",)],
    "proveedores/02": [(1,), (2,), (3,), (4,)],
    "proveedores/03": [(1,), (2,), (3,), (4,)],
    "proveedores/04": [(1,), (4,)],
    "proveedores/05": [(1,)],
    "proveedores/06": [(1,), (3,)],
    "proveedores/07": [(1,)],
    "proveedores/08": [(1,), (3,), (4,)],
    "proveedores/09": [
        (1, 2), (1, 3), (1, 4), (1, 5),
        (2, 1), (2, 4), (2, 5),
        (3, 1), (3, 2), (3, 4), (3, 5),
        (4, 1), (4, 2), (4, 3),
        (5, 1), (5, 2), (5, 4),
    ],
    "proveedores/10": [(1,), (2,), (3,), (4,), (5,), (6,), (8,)],
    "proveedores/11": [(2,), (4,)],
    "proveedores/12": [(5,)],
    # ----------------------------------------------------------------- vuelos
    "vuelos/a": [(1,)],
    "vuelos/b": [("Ana",)],
    "vuelos/c": [(2,), (3,), (6,)],
    "vuelos/d": [(101,), (103,), (104,), (106,)],
    "vuelos/e": [("Bruno",), ("Carla",)],
    "vuelos/f": [(1,), (4,)],
    "vuelos/g": [(2,), (5,)],
    "vuelos/h": [(1,)],
    "vuelos/i": [(2,)],
    "vuelos/j": [(690000,)],
    # ------------------------------------------------------------ universidad
    "universidad/a": [("Ana Sosa",), ("Luis Diaz",)],
    "universidad/b": [("Bases de Datos",), ("Disenio de Sistemas",), ("Analisis Numerico",)],
    "universidad/c": [("Ana Sosa",), ("Pedro Gil",)],
    "universidad/d": [("I. Teach",)],
    "universidad/e": [("M. Gomez",), ("R. Lopez",), ("S. Paz",)],
    "universidad/f": [("JR", 20.5), ("SR", 22.5), ("FR", 18), ("SO", 19)],
    "universidad/g": [("SR", 22.5), ("FR", 18), ("SO", 19)],
    "universidad/h": [("I. Teach", 1), ("R. Lopez", 1)],
    "universidad/i": [("Ana Sosa",)],
    "universidad/j": [("Nico Lago",)],
    "universidad/k": [(18, "FR"), (19, "SO"), (20, "JR"), (20, "SO"),
                      (21, "JR"), (22, "SR"), (23, "SR")],
    # ---------------------------------------------------------------- empresa
    "empresa/a": [("Martin", 38)],
    "empresa/b": [(1,), (2,), (5,)],
    "empresa/c": [("Laura",)],
    "empresa/d": [(1,), (2,)],
    "empresa/e": [(1,)],
    "empresa/f": [("Laura",), ("Paula",)],
}
