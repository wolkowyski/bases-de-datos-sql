"""Expected result of every exercise on the sample data in sql/*/datos.sql.

They come from reading the data, not from running the queries. Each result is a
list of rows. Repeated rows matter (a query that returns the same row twice
fails), and so does the order when the query has an ORDER BY.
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
    # ----------------------------------------------------------------- musica
    "musica/01": [("Madrugada",), ("Monte adentro",), ("Marea",)],
    "musica/02": [(9,)],
    "musica/03": [("Pop", 4), ("Chamamé", 3), ("Rock", 3), ("Electrónica", 1)],
    "musica/04": [("Madrugada", 4), ("Marea", 4), ("Barro", 3)],
    "musica/05": [("Chamamé", 6), ("Pop", 6)],
    "musica/06": [("2025-05", 2), ("2025-06", 9), ("2025-07", 6)],
    "musica/07": [("Los Litoraleños - Monte adentro (sin álbum)",), ("Mora Vidal - Otra vuelta (sin álbum)",),
                  ("Río Adentro - Kilómetro mil (sin álbum)",)],
    "musica/08": [("Monte adentro", 260), ("Otra vuelta", 240), ("Barro", 300), ("Sur", 400)],
    "musica/09": [("Otra vuelta",), ("Al margen",), ("Sur",), ("Domingo",)],
    "musica/10": [("Ana", 6), ("Bruno", 4), ("Carla", 4)],
    # ----------------------------------------------------------------- futbol
    "futbol/01": [("Ibarra", "555-0101"), ("Luna", "555-0104")],
    "futbol/02": [("Benítez",), ("Escobar",)],
    "futbol/03": [("Acosta",), ("Benítez",), ("Cardozo",), ("Duarte",), ("Escobar",), ("Gómez",)],
    "futbol/04": [("Ibarra",), ("Juárez",)],
    "futbol/05": [("Acosta",)],
    "futbol/06": [("Benítez",), ("Cardozo",), ("Escobar",), ("Ferro",), ("Gómez",)],
    "futbol/07": [("Acosta",), ("Ibarra",)],
    "futbol/08": [("Ibarra", 7), ("Krause", 11)],
    "futbol/09": [("Ibarra",), ("Juárez",)],
    "futbol/10": [("América", 2), ("Unión Norte", 2)],
    # ------------------------------------------------------------ facturacion
    "facturacion/01": [("Almacén Sol",), ("Casa Norte",)],
    "facturacion/02": [(1, "Barranqueras"), (2, "Villa Ángela"), (4, "Oberá")],
    "facturacion/03": [(1, "Candado")],
    "facturacion/04": [("Hugo",)],
    "facturacion/05": [(3, "Tarugo"), (4, "Taladro"), (7, "Pincel"), (8, "Enchufe")],
    "facturacion/06": [(12,)],
    "facturacion/07": [("Lija", 20), ("Pincel", 15), ("Tarugo", 13), ("Taladro", 12), ("Cinta", 11), ("Enchufe", 9),
                       ("Bisagra", 8), ("Martillo", 7), ("Destornillador", 6), ("Candado", 5)],
    "facturacion/08": [("Rosa",)],
    # ------------------------------------------------------------------- rrhh
    "rrhh/a": [("Emilia", 500000), ("Fermín", 550000)],
    "rrhh/b": [(1,), (3,)],
    "rrhh/c": [("Abril",), ("Bautista",)],
    "rrhh/d": [("Abril", 46), ("Bautista", 36), ("Celeste", 50)],
    "rrhh/e": [("Fermín", 550000)],
    "rrhh/f": [("Abril",)],
    "rrhh/g": [("Bautista",), ("Damián",)],
    "rrhh/h": [("Archivo", 3000000, 600000), ("Museo", 1000000, None)],
}

# The day of the ages in rrhh/d: a birthday, and the eve of another one.
TODAY = "2026-12-27"
