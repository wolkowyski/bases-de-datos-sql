<div align="center">

<img src="docs/img/logo.svg" alt="Logo: a database with SQL written on it, and around it six discs with the symbols of relational algebra: projection, selection, rename, join, union and intersection" width="170">

# Databases: solved coursework

**The guides of six units, solved and explained: 18 entity-relationship models, relational algebra and 75 SQL queries.**

Each unit has its page. The queries and the tables run on SQLite and on PostgreSQL,<br>and the relational algebra, on an evaluator written in Python.

<a href="#-installation"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/en/download-windows-dark.svg"><img src="docs/img/en/download-windows-light.svg" alt="Install on Windows" height="46"></picture></a>
<a href="#-installation"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/en/download-linux-dark.svg"><img src="docs/img/en/download-linux-light.svg" alt="Install on Linux" height="46"></picture></a>

<a href="https://github.com/wolkowyski/bases-de-datos-sql/actions/workflows/tests.yml"><img src="https://img.shields.io/github/actions/workflow/status/wolkowyski/bases-de-datos-sql/tests.yml?branch=main&style=flat-square&label=tests" alt="tests"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-6e7681?style=flat-square" alt="license: MIT"></a>

<img src="https://img.shields.io/badge/PostgreSQL%2017%20%C2%B7%2019-336791?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL 17 · 19">
<img src="https://img.shields.io/badge/SQLite-0F5C88?style=flat-square&logo=sqlite&logoColor=white" alt="SQLite">
<img src="https://img.shields.io/badge/Python%203.10%2B-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.10+">

**English** · [Español](README.es.md)

[What is inside](#-what-is-inside) &nbsp;·&nbsp;
[Installation](#-installation) &nbsp;·&nbsp;
[The units](#-the-units) &nbsp;·&nbsp;
[The schemas](#-the-schemas) &nbsp;·&nbsp;
[How it works](#-how-it-works) &nbsp;·&nbsp;
[Questions](#-questions) &nbsp;·&nbsp;
[Contributing](#-contributing) &nbsp;·&nbsp;
[The group](#-the-group)

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/en/division-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/en/division-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/en/division-dark.svg">
  <img src="docs/img/en/division-light.svg" alt="The relational division step by step. Five suppliers sell something; with two red parts there should be ten pairs, and five are missing. Suppliers 2, 4 and 5 have a gap. The other two, 1 and 3, sell every red part" width="100%">
</picture>

<sub>The relational division, with the data of exercise 1.6. Suppliers 1 and 3 have every pair, so they are the answer.</sub>

</div>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/what-dark.svg"><img src="docs/img/icons/what-light.svg" alt="" width="26" align="absmiddle"></picture> What is inside

| Unit | Topic | What it has |
|:---:|---|---|
| 1 | [Introduction to databases](docs/unidad-1-introduccion.md) | 9 questions: the levels of a database, the layers of a DBMS and transactions |
| 2 | [Entity-relationship model](docs/unidad-2-modelo-entidad-relacion.md) | 18 scenarios with their diagram, how to read it and their tables in SQL |
| 3 | [The relational model](docs/unidad-3-modelo-relacional.md) | 8 exercises on keys, the rules to go from a diagram to the tables, and [normalization](docs/unidad-3-normalizacion.md) in four examples |
| 4 | [Relational algebra](docs/unidad-4-algebra-relacional.md) | 36 exercises step by step, with the result of each expression |
| 5 | [SQL](docs/unidad-5-sql.md) | 39 queries, each one with its reasoning and its rows |
| 6 | [Storage and access to the data](docs/unidad-6-almacenamiento.md) | 12 questions: disks, files and indexes |
| + | [Practice](docs/practica.md) | 36 more exercises on four new databases, in SQL and in algebra |

Three of the units meet in the same data. This is exercise 1.1, from the diagram to the answer:

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/en/units-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/en/units-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/en/units-dark.svg">
  <img src="docs/img/en/units-light.svg" alt="Which suppliers sell a red part, in the three units: the diagram with Proveedores, Catalog and Parts; four steps of relational algebra; and the SQL query. The answer is Big Red Tool, Perfunctory Parts and Yosemite Sham" width="100%">
</picture>

The pages of each unit are in Spanish, like the assignments.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/install-dark.svg"><img src="docs/img/icons/install-light.svg" alt="" width="26" align="absmiddle"></picture> Installation

You only need [Python](https://www.python.org/downloads/) 3.10 or newer. SQLite comes with it.

<details open>
<summary><b>Windows</b></summary>

```powershell
git clone https://github.com/wolkowyski/bases-de-datos-sql.git
cd bases-de-datos-sql
py consultar.py proveedores/06
```

Without Git, [download the ZIP](https://github.com/wolkowyski/bases-de-datos-sql/archive/refs/heads/main.zip), extract it and open a terminal in its folder.

</details>

<details>
<summary><b>Linux</b></summary>

```bash
git clone https://github.com/wolkowyski/bases-de-datos-sql.git
cd bases-de-datos-sql
python3 consultar.py proveedores/06
```

</details>

<details>
<summary><b>On PostgreSQL, with Docker</b></summary>

The commands are the same on both systems. The last one opens a console to write your own queries.

```bash
docker run -d --rm --name bd -e POSTGRES_PASSWORD=bd postgres:19
docker cp sql bd:/sql
docker exec bd psql -U postgres -f /sql/proveedores/esquema.sql -f /sql/proveedores/datos.sql
docker exec bd psql -U postgres -f /sql/proveedores/consultas/06.sql
docker exec -it bd psql -U postgres
```

`docker stop bd` turns it off and deletes it.

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/features-dark.svg"><img src="docs/img/icons/features-light.svg" alt="" width="26" align="absmiddle"></picture> The units

### Unit 2: how is a scenario modeled?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/unidad-2/der-5-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/unidad-2/der-5-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/unidad-2/der-5-dark.svg">
  <img src="docs/img/unidad-2/der-5-light.svg" alt="Diagram of a hospital: doctors, nurses and administrative staff are kinds of staff, and each one has its own relationship with the patients" width="100%">
</picture>

Entities in blue, relationships in red and hierarchies in green. A thick line means that every element takes part, and the arrow with a 1, that it does so only once: each patient is registered by exactly one administrative employee.

| Page | Scenarios |
|---|---|
| **[The coursework](docs/unidad-2-modelo-entidad-relacion.md)** | [University](docs/unidad-2-modelo-entidad-relacion.md#1-universidad) · [Company](docs/unidad-2-modelo-entidad-relacion.md#2-empresa) · [Sales](docs/unidad-2-modelo-entidad-relacion.md#3-ventas) · [Car dealer](docs/unidad-2-modelo-entidad-relacion.md#4-concesionaria) · [Hospital](docs/unidad-2-modelo-entidad-relacion.md#5-hospital) · [Faculty](docs/unidad-2-modelo-entidad-relacion.md#6-facultad) · [Faculty with exams](docs/unidad-2-modelo-entidad-relacion.md#7-facultad-con-evaluaciones) · [Streaming](docs/unidad-2-modelo-entidad-relacion.md#10-plataforma-de-streaming) |
| **[The guide](docs/unidad-2-guia.md)** | [Who teaches what](docs/unidad-2-guia.md#2-quién-dicta-qué) · [Research projects](docs/unidad-2-guia.md#3-proyectos-de-investigación) · [Employees and children](docs/unidad-2-guia.md#4-empleados-departamentos-e-hijos) · [Record label](docs/unidad-2-guia.md#5-una-discográfica) · [Airport](docs/unidad-2-guia.md#6-el-aeropuerto) · [Pharmacies](docs/unidad-2-guia.md#7-farmacias) · [Art gallery](docs/unidad-2-guia.md#8-una-galería-de-arte) |
| **[Larger ones](docs/unidad-2-mas-escenarios.md)** | [Online bookshop](docs/unidad-2-mas-escenarios.md#una-librería-por-internet) · [Building administration](docs/unidad-2-mas-escenarios.md#una-administradora-de-consorcios) · [NGOs](docs/unidad-2-mas-escenarios.md#organizaciones-no-gubernamentales) |

Each scenario ends in [an SQL file](sql/modelos) that creates its tables. The tests check that they reject what the scenario does not allow, such as paying with the card of someone else.

### Unit 4: how do you ask for "every"?

*Suppliers that sell every red part* is a division, and SQL has no operator for it. Several exercises are like this. There are three ways to write them here.

**Counting.** The supplier sells as many red parts as there are:

```sql
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja'
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (SELECT COUNT(*) FROM Parts WHERE color = 'roja');
```

**With a double negation.** There is no red part that the supplier does not sell:

```sql
SELECT p.sid
FROM Proveedores p
WHERE NOT EXISTS (
    SELECT pt.pid FROM Parts pt WHERE pt.color = 'roja'
    EXCEPT
    SELECT c.pid FROM Catalog c WHERE c.sid = p.sid
);
```

**In relational algebra,** where the division does exist. This is the evaluator of the repo:

```python
>>> import motor
>>> db = motor.relations(motor.sqlite_connection("proveedores"))
>>> red = db["Parts"].select(lambda p: p.color == "roja").project("pid")
>>> db["Catalog"].project("sid", "pid") / red
Relation(('sid',), [(1,), (3,)])
```

The animation at the top follows that division step by step. The page of the unit has [the rest of the exercises](docs/unidad-4-algebra-relacional.md), and also what the algebra cannot do: add up a column, or find who is certified for the most aircraft.

### Unit 5: what does each query answer?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/query-phone-dark.webp">
  <source media="(max-width: 600px)" srcset="docs/img/query-phone-light.webp">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/query-dark.webp">
  <img src="docs/img/query-light.webp" alt="Terminal: consultar.py lists the exercises. Then vuelos/i and proveedores/06 show their statement, their SQL, the rows and the line that says that the relational algebra gives the same" width="100%">
</picture>

`consultar.py` shows the statement, the query and its rows. Half of the exercises are also solved in relational algebra, and it says whether both give the same. Every query is explained in [unit 5](docs/unidad-5-sql.md) or in [the practice](docs/practica.md).

### Where is the SQL?

Each query and each model is a text file that you can open, change and run again:

| Folder | What it has |
|---|---|
| `sql/<schema>/consultas/` | 75 files, one for each query, with its statement at the top |
| `sql/<schema>/esquema.sql` and `datos.sql` | The tables and the sample data of the eight schemas |
| [`sql/modelos/`](sql/modelos) | 24 files: the tables of the scenarios of units 2 and 3, and the four examples of normalization |

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/csv-dark.svg"><img src="docs/img/icons/csv-light.svg" alt="" width="26" align="absmiddle"></picture> The schemas

The four of the SQL guide, in the same notation as unit 2. Each one has its sample data, chosen so that every question has an answer worth looking at. [The four of the practice](docs/practica.md) are on their page.

<details open>
<summary><b>Suppliers and parts</b></summary>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/er-proveedores-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/er-proveedores-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/er-proveedores-dark.svg">
  <img src="docs/img/er-proveedores-light.svg" alt="Proveedores and Parts are related by Catalog, many to many, with the attribute cost" width="100%">
</picture>

A many-to-many relationship with an attribute, the price. That is why `Catalog` is a table of its own and its key is the pair.

`Proveedores(`<ins>`sid`</ins>`, sname, address)` · `Parts(`<ins>`pid`</ins>`, pname, color)` · `Catalog(`<ins>`sid, pid`</ins>`, cost)`

[`esquema.sql`](sql/proveedores/esquema.sql) · [`datos.sql`](sql/proveedores/datos.sql) · [queries](sql/proveedores/consultas)

</details>

<details>
<summary><b>Flights and pilots</b></summary>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/er-vuelos-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/er-vuelos-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/er-vuelos-dark.svg">
  <img src="docs/img/er-vuelos-light.svg" alt="Empleados and Avión are related by Certificados, many to many. Vuelos stands alone" width="100%">
</picture>

`Vuelos` has no relationship with the rest. The queries link it by comparing the distance with the range of the aircraft. A pilot is an employee with at least one certification. The table `Avión` has its accent, as in the guide, and works on both engines.

`Vuelos(`<ins>`flno`</ins>`, from, to, distance, departs, arrives)` · `Avión(`<ins>`aid`</ins>`, aname, cruisingrange)` · `Empleados(`<ins>`eid`</ins>`, ename, salary)` · `Certificados(`<ins>`eid, aid`</ins>`)`

[`esquema.sql`](sql/vuelos/esquema.sql) · [`datos.sql`](sql/vuelos/datos.sql) · [queries](sql/vuelos/consultas)

</details>

<details>
<summary><b>Students and classes</b></summary>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/er-universidad-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/er-universidad-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/er-universidad-dark.svg">
  <img src="docs/img/er-universidad-light.svg" alt="Student and Class are related by Inscripto, many to many. Each Class has exactly one Faculty, through Dicta" width="100%">
</picture>

Each class always has one teacher, so `Dicta` needs no table: it is the column `fid` of `Class`.

`Student(`<ins>`snum`</ins>`, sname, major, level, age)` · `Class(`<ins>`name`</ins>`, meets_at, room, fid)` · `Inscripto(`<ins>`snum, cname`</ins>`)` · `Faculty(`<ins>`fid`</ins>`, fname, deptid)`

[`esquema.sql`](sql/universidad/esquema.sql) · [`datos.sql`](sql/universidad/datos.sql) · [queries](sql/universidad/consultas)

</details>

<details>
<summary><b>Employees and departments</b></summary>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/er-empresa-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/er-empresa-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/er-empresa-dark.svg">
  <img src="docs/img/er-empresa-light.svg" alt="Emp and Dept are related by Works, many to many, with the attribute pct_time, and by Gerencia: each Dept has exactly one manager" width="100%">
</picture>

Two relationships between the same entities. Working in a department is many to many, with a percentage of the time. Each department, instead, has one manager, in the column `managerid`.

`Emp(`<ins>`eid`</ins>`, ename, age, salary)` · `Works(`<ins>`eid, did`</ins>`, pct_time)` · `Dept(`<ins>`did`</ins>`, dname, budget, managerid)`

[`esquema.sql`](sql/empresa/esquema.sql) · [`datos.sql`](sql/empresa/datos.sql) · [queries](sql/empresa/consultas)

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/how-dark.svg"><img src="docs/img/icons/how-light.svg" alt="" width="26" align="absmiddle"></picture> How it works

| File | What it does |
|---|---|
| [`motor.py`](motor.py) | Loads a schema with its data in SQLite, in memory, and runs a query |
| [`algebra/relacional.py`](algebra/relacional.py) | The evaluator: a relation is a set of tuples with named attributes, and σ, π, ρ, ⋈, ×, ∪, ∩, − and ÷ are its operations |
| [`algebra/unidad4.py`](algebra/unidad4.py), [`practica.py`](algebra/practica.py) | The solutions, one function each |
| [`consultar.py`](consultar.py) | The console |

The evaluator works with sets, as in the theory. Rows are never repeated and their order does not matter. Each operation returns another relation, so they can be combined. The division is written with its definition, `π(R) − π((π(R) × S) − R)`, the one of the animation at the top.

<details>
<summary><b>Commands of consultar.py</b></summary>

| Command | What it shows |
|---|---|
| `py consultar.py` | The 75 exercises, with their statements |
| `py consultar.py vuelos` | All the exercises of a schema: `proveedores`, `vuelos`, `universidad`, `empresa`, `musica`, `futbol`, `facturacion` or `rrhh` |
| `py consultar.py vuelos/d` | One exercise |

On Linux, `python3` instead of `py`. It ends with code 1 if the exercise does not exist.

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/questions-dark.svg"><img src="docs/img/icons/questions-light.svg" alt="" width="26" align="absmiddle"></picture> Questions

<details>
<summary><b>Can I try it with other data?</b></summary>

Yes. Change the `datos.sql` of a schema and run `consultar.py` again: it loads everything from the start each time.

</details>

<details>
<summary><b>Do both engines always give the same?</b></summary>

With the data of the repo, yes. There is one difference to keep in mind: `LIKE` ignores capital letters in SQLite and not in PostgreSQL, so an aircraft called `boeing 737`, in lower case, would only be a Boeing in SQLite.

</details>

<details>
<summary><b>Does it run on MySQL?</b></summary>

It was not tried. The quotes of `"from"` and `"to"` would need the mode `ANSI_QUOTES`.

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/dev-dark.svg"><img src="docs/img/icons/dev-light.svg" alt="" width="26" align="absmiddle"></picture> Contributing

```bash
python3 -m pip install -r requirements-test.txt
python3 -m pytest
python3 -m ruff check .
```

That runs the 464 tests of SQLite, in less than a second: the results of every exercise, edge cases such as ties and empty tables, the constraints of the models, and that the pages show what the code gives. With the variable `PG_DSN` they are 675, because the SQL also runs on PostgreSQL:

```bash
docker run -d --rm --name bd-tests -e POSTGRES_PASSWORD=bd -p 127.0.0.1:55432:5432 postgres:19
PG_DSN=postgresql://postgres:bd@127.0.0.1:55432/postgres python3 -m pytest
```

In PowerShell, write `$env:PG_DSN = "postgresql://…"` first and then `py -m pytest`. Use an empty database: the tests delete and create a schema with the name of each folder of `sql/`. GitHub Actions runs them with each change, on Linux with PostgreSQL 17 and 19, and on Windows with SQLite.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/report-dark.svg"><img src="docs/img/icons/report-light.svg" alt="" width="26" align="absmiddle"></picture> The group

Group 20 did the coursework of units 2, 4 and 5 for *Bases de Datos* (Databases), Information Systems Engineering, UTN Facultad Regional Resistencia, 2026. We are Ulises Benjamín Aguirre, Gustavo Félix Fernández Calvi, Lautaro Adrián Gómez Basto, Guillermo Claudio Emmanuel Husak, José Andrés Markiewicz and [Braian Leonel Wolkowyski](https://github.com/wolkowyski), who added the other guides and the practice afterwards.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/license-dark.svg"><img src="docs/img/icons/license-light.svg" alt="" width="26" align="absmiddle"></picture> License

[MIT](LICENSE) © 2026 the six members of Group 20. It does not cover the [SQL guide](docs/consigna/Guia_TP_SQL.pdf), which belongs to the course. The statements come from the guides of the course and, most of them, from *Database Management Systems*, by Ramakrishnan and Gehrke. The sample data is ours.
