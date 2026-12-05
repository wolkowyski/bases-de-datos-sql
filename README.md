# Bases de Datos · Guía de SQL y álgebra relacional

[![SQL](https://img.shields.io/badge/SQL-PostgreSQL%2017%20%C2%B7%2019%20%2B%20SQLite-336791?style=flat&logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=flat&logo=python&logoColor=white)](https://www.python.org/)
[![Tests](https://github.com/wolkowyski/bases-de-datos-sql/actions/workflows/tests.yml/badge.svg)](https://github.com/wolkowyski/bases-de-datos-sql/actions/workflows/tests.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Trabajos prácticos de **Bases de Datos** (UTN FRRe, 2026): modelo entidad-relación, álgebra relacional y SQL.

Este repositorio contiene:
- Las **39 consultas** de la guía de SQL. Corren sobre esquemas con datos de prueba, en **SQLite y PostgreSQL**, y cada resultado se compara con uno calculado a mano.
- Las soluciones de **álgebra relacional**, programadas en Python. Los tests comprueban que dan el mismo resultado que las consultas SQL equivalentes.

Trabajo del **Grupo 20**, del que formé parte (Braian Wolkowyski).

📄 [Guía de SQL (consigna)](doc/consigna/Guia_TP_SQL.pdf) · 🧮 [Álgebra relacional transcripta](doc/unidad-4-algebra-relacional.md)

> Las tres carpetas **tal cual se entregaron** están en [`entrega-2026/`](entrega-2026) (tag [`entrega-2026`](https://github.com/wolkowyski/bases-de-datos-sql/tree/entrega-2026)). Las consultas de [`sql/`](sql) son las de la entrega, salvo cinco que tenían errores ([qué cambió](#qué-cambió-respecto-de-la-entrega)).

---

## Qué hay

| Unidad | Tema | Qué se entregó | Qué hay en el repo |
|---|---|---|---|
| 2 | Modelo entidad-relación | 8 diagramas ([PDF](entrega-2026/Carpeta%20TP%20Unidad%202%20-%20Modelo%20entidad-relaci%C3%B3n.pdf)) | [Abajo](#unidad-2-modelo-entidad-relación) están el índice y dos de los diagramas. |
| 4 | Álgebra relacional | Carpeta manuscrita ([PDF](entrega-2026/Carpeta%20TP%20Unidad%204%20-%20%C3%81lgebra%20relacional.pdf)) | La carpeta [transcripta con notación matemática](doc/unidad-4-algebra-relacional.md) y [programada en Python](algebra/unidad4.py), con tests. |
| 5 | SQL | 39 consultas ([PDF](entrega-2026/Carpeta%20TP%20Unidad%205%20-%20SQL.pdf)) | [Un archivo por consulta](sql), cada uno con el enunciado, más los esquemas y los datos de prueba. |

## Probarlo

Solo hace falta Python 3.10 o posterior; no hay que instalar nada:

```text
> py consultar.py vuelos/d
== vuelos/d
2.d Identifique los vuelos que pueden ser piloteados por cada piloto cuyo salario sea mayor a $100,000.

-- A flight qualifies when there is no well-paid pilot who cannot fly it.
-- Only employees with a certification are pilots (Diego earns 150,000 but is
-- not a pilot, so he must not be counted).
SELECT V.flno
FROM Vuelos V
WHERE NOT EXISTS (
    SELECT 1
    FROM Empleados E
    WHERE E.salary > 100000
      AND E.eid IN (SELECT eid FROM Certificados)
      AND NOT EXISTS (
          SELECT 1
          FROM Certificados C
          JOIN Avión A ON A.aid = C.aid
          WHERE C.eid = E.eid
            AND A.cruisingrange >= V.distance
      )
);

 flno
 ----
 101
 103
 104
 106
 (4 filas)

 Álgebra relacional (unidad 4): 4 filas, igual que SQL
```

Cómo usarlo:
- `py consultar.py` lista todos los ejercicios.
- `py consultar.py universidad` muestra todos los ejercicios de un esquema.
- En Linux o macOS se usa `python3` en lugar de `py`.

## Los esquemas

Son los de la guía (tomados del libro de Ramakrishnan y Gehrke), con los nombres de tablas y columnas de la consigna. Cada esquema tiene su [`esquema.sql`](sql/proveedores/esquema.sql) y su [`datos.sql`](sql/proveedores/datos.sql).

```mermaid
erDiagram
    Proveedores ||--o{ Catalog : vende
    Parts ||--o{ Catalog : "se vende en"
    Proveedores {
        int sid PK
        string sname
        string address
    }
    Parts {
        int pid PK
        string pname
        string color
    }
    Catalog {
        int sid PK, FK
        int pid PK, FK
        numeric cost
    }
```

```mermaid
erDiagram
    Empleados ||--o{ Certificados : tiene
    Avion ||--o{ Certificados : habilita
    Vuelos {
        int flno PK
        string from
        string to
        int distance
        time departs
        time arrives
    }
    Avion {
        int aid PK
        string aname
        int cruisingrange
    }
    Certificados {
        int eid PK, FK
        int aid PK, FK
    }
    Empleados {
        int eid PK
        string ename
        int salary
    }
```

```mermaid
erDiagram
    Faculty ||--o{ Class : dicta
    Class ||--o{ Inscripto : tiene
    Student ||--o{ Inscripto : cursa
    Student {
        int snum PK
        string sname
        string major
        string level
        int age
    }
    Class {
        string name PK
        string meets_at
        string room
        int fid FK
    }
    Inscripto {
        int snum PK, FK
        string cname PK, FK
    }
    Faculty {
        int fid PK
        string fname
        int deptid
    }
```

```mermaid
erDiagram
    Emp ||--o{ Works : trabaja
    Dept ||--o{ Works : emplea
    Emp ||--o{ Dept : gerencia
    Emp {
        int eid PK
        string ename
        int age
        numeric salary
    }
    Works {
        int eid PK, FK
        int did PK, FK
        int pct_time
    }
    Dept {
        int did PK
        string dname
        numeric budget
        int managerid FK
    }
```

En `Vuelos`, las columnas `from` y `to` son palabras reservadas de SQL, así que siempre van entre comillas dobles (`V."from"`). La tabla `Avión` lleva tilde en el esquema, igual que en la consigna; en los diagramas figura sin tilde para que se vean bien.

## Cómo se prueba

1. **Datos pensados para cada consulta.** Para que una consulta mal hecha no pueda dar el resultado correcto por casualidad, cada `datos.sql` está armado de modo que cada consulta tenga una respuesta no trivial. Incluye los casos borde:
   - dos partes empatadas como las más caras;
   - un proveedor que solo cumple el ejercicio 1.3 por su dirección;
   - un empleado que gana más de 100.000 pero no es piloto;
   - un profesor que no dicta ninguna clase;
   - un empate entre dos niveles para la misma edad.

   Cada archivo explica sus casos en un comentario al principio.
2. **Resultado esperado calculado a mano**, en [`tests/esperado.py`](tests/esperado.py), sin mirar las consultas.
3. **Cada consulta corre en SQLite y en PostgreSQL.** El CI prueba PostgreSQL 19 (con Python 3.15) y PostgreSQL 17 (con Python 3.10, el mínimo). Se compara como multiconjunto, así que si una consulta devuelve una fila repetida, el test falla.
4. **El álgebra relacional da lo mismo.** Las 20 expresiones de la unidad 4 (proveedores y vuelos) se evalúan sobre los mismos datos con un [evaluador propio](algebra/relacional.py) (σ, π, ρ, ⋈, ×, ∪, ∩, − y ÷), y se comparan con el mismo resultado esperado.

```mermaid
flowchart LR
    D[("datos.sql<br/>casos borde")] --> S["consultas SQL<br/>SQLite y PostgreSQL"]
    D --> A["álgebra relacional<br/>evaluador en Python"]
    E["tests/esperado.py<br/>calculado a mano"]
    S -- "¿mismo multiconjunto?" --> E
    A -- "¿mismo conjunto?" --> E
```

Ninguno de esos tres caminos (cálculo a mano, SQL y álgebra) depende de los otros, y los tres coinciden. También comprobé que los tests fallan con las cinco consultas de la entrega que tenían errores.

```bash
pip install -r requirements-test.txt
python -m pytest                     # solo SQLite
pip install ruff==0.17.6 && ruff check .   # lint, igual que el CI

# También en PostgreSQL:
docker run -d --rm --name bd -e POSTGRES_PASSWORD=bd -p 5432:5432 postgres:19
PG_DSN=postgresql://postgres:bd@localhost:5432/postgres python -m pytest
```

Para cargar un esquema a mano y hacer consultas propias en PostgreSQL:

```bash
psql -h localhost -U postgres -f sql/proveedores/esquema.sql -f sql/proveedores/datos.sql
```

## Qué cambió respecto de la entrega

**SQL.** Cada archivo modificado lo explica en su encabezado.

| Ejercicio | Problema en la entrega | Corrección |
|---|---|---|
| [1.9](sql/proveedores/consultas/09.sql) | Cada par de proveedores aparecía una vez por cada parte en la que el primero es más caro. | `SELECT DISTINCT`. |
| [2.c](sql/vuelos/consultas/c.sql) | `V.from` y `V.to` sin comillas: son palabras reservadas y la consulta no corría. | `V."from"`, `V."to"`. |
| [2.d](sql/vuelos/consultas/d.sql) | Listaba cada par (piloto, vuelo). La consigna pide los vuelos que puede pilotear *cada* piloto bien pago, que es una división. Así lo resolvió el grupo en álgebra relacional. | División con doble `NOT EXISTS`. Solo cuentan como pilotos los empleados con alguna certificación. |
| [3.d](sql/universidad/consultas/d.sql) | Listaba los profesores con alguna clase, sin comprobar que dictaran en *todas* las aulas. | División con `NOT EXISTS (… EXCEPT …)`. |
| [4.a](sql/empresa/consultas/a.sql) | Las subconsultas devolvían `W.did` en lugar de `W.eid`, así que comparaban ids de empleados con ids de departamentos. | `W.eid`. |

**Álgebra relacional.** Los detalles están en la [transcripción](doc/unidad-4-algebra-relacional.md).
- **3.11** se corrigió: la entrega devolvía todas las partes de Yosemite Sham, no las más caras.
- **5.4** se corrigió: dividía por todos los empleados que ganan más de 100.000. Basta uno que no sea piloto para que el resultado quede vacío.
- **3.7** se agregó: no estaba en la carpeta.
- **5.9** se agregó: la carpeta decía que no se puede expresar, pero contar hasta un número fijo sí se puede.

**Una aclaración.** La consigna del 3.h en español es ambigua: dice "que *toma* clases en el aula R128". Se mantuvo la interpretación del grupo, que cuenta las clases que cada profesor dicta en esa aula. El enunciado original del libro pide los profesores que dictan *solamente* en R128.

## Unidad 2: modelo entidad-relación

La carpeta tiene 8 diagramas en notación de Chen:

| N.º | Dominio | Qué modela |
|---|---|---|
| 1 | Universidad | Vínculo ternario *Dicta* entre Profesor, Curso y Aula, en tres versiones (sin atributos, con atributos y con participación total). |
| 2 | Empresa | Empleados con autorrelación *Supervisa*; clientes y proyectos. |
| 3 | Ventas | Cliente, Pedido y Producto, con la cantidad como atributo del vínculo *Incluye*. |
| 4 | Concesionaria | Venta, Vehículo y Cliente; Pago como entidad débil de Venta. |
| 5 | Hospital | Jerarquía *ES* de Personal (Doctor, Enfermero, Administrativo) y sus vínculos con Paciente. |
| 6 | Facultad | Profesor, Curso y Facultad; Curso especializado en Grado y Posgrado. |
| 7 | Facultad | El 6 más Estudiante y Evaluaciones. |
| 10 | Streaming | Usuarios, planes, dispositivos y contenidos; Película y Serie como especialización, y Episodio y Lista como entidades débiles. |

| Hospital (5) | Streaming (10) |
|---|---|
| ![DER del hospital](capturas/der-5-hospital.png) | ![DER de la plataforma de streaming](capturas/der-10-streaming.png) |

## Estructura

```text
entrega-2026/         las tres carpetas tal como se entregaron (PDF)
doc/
  consigna/           guía de SQL de la cátedra
  unidad-4-algebra-relacional.md
sql/
  proveedores/        esquema.sql, datos.sql y consultas/01.sql … 12.sql
  vuelos/             consultas/a.sql … j.sql
  universidad/        consultas/a.sql … k.sql
  empresa/            consultas/a.sql … f.sql
algebra/
  relacional.py       evaluador de álgebra relacional
  unidad4.py          las soluciones de la unidad 4
tests/                resultados esperados y tests (pytest)
motor.py              carga los esquemas y corre las consultas en SQLite
consultar.py          herramienta de consola
```

## Límites

- **El álgebra no cubre toda la guía.** Las 20 expresiones son las de la unidad 4, sobre los esquemas de proveedores y vuelos. Las consultas de universidad y empresa, y las de vuelos con agregaciones (`COUNT`, `SUM`, `MAX`), se comprueban solo contra el resultado calculado a mano: el álgebra relacional básica no tiene agregación.
- **Datos chicos a propósito.** Cada tabla tiene pocas filas, elegidas para los casos borde. Sirven para comprobar que las consultas son correctas, no para medir rendimiento ni comparar planes de ejecución.
- **Dos motores.** Las consultas se prueban en SQLite y PostgreSQL. No se probaron en otros motores. Por ejemplo, MySQL solo acepta las comillas dobles de `"from"` y `"to"` si se activa el modo `ANSI_QUOTES`.
- **El evaluador es didáctico.** Trabaja con conjuntos en memoria y evalúa las expresiones tal como están escritas, sin optimizarlas.
- **Los diagramas entidad-relación son imágenes.** Están en el PDF de la entrega (y dos en `capturas/`); no hay un esquema SQL derivado de ellos ni nada que los compruebe automáticamente.

## Licencia

El código y las consultas tienen licencia [MIT](LICENSE). La [guía de SQL](doc/consigna/Guia_TP_SQL.pdf) es material de la cátedra y se incluye como referencia. Los esquemas y los enunciados son los del libro *Sistemas de Gestión de Bases de Datos* (Ramakrishnan y Gehrke, 3.ª ed.). Los datos de prueba son propios.
