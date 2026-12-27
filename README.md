<div align="center">

<img src="docs/img/logo.svg" alt="Logo: the division sign made with the shapes of an entity-relationship diagram. The bar is an entity called SQL and the two dots are its attributes" width="170">

# Databases: SQL and algebra

**39 SQL queries that give the answer worked out by hand, on SQLite and on PostgreSQL.**

The coursework of a databases subject, made to run: entity-relationship model, relational algebra and SQL.<br>Twenty of the queries are also solved in relational algebra, with an evaluator written in Python.

<a href="#-installation"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/en/download-windows-dark.svg"><img src="docs/img/en/download-windows-light.svg" alt="Install on Windows" height="46"></picture></a>
<a href="#-installation"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/en/download-linux-dark.svg"><img src="docs/img/en/download-linux-light.svg" alt="Install on Linux" height="46"></picture></a>

<a href="https://github.com/wolkowyski/bases-de-datos-sql/actions/workflows/tests.yml"><img src="https://img.shields.io/github/actions/workflow/status/wolkowyski/bases-de-datos-sql/tests.yml?branch=main&style=flat-square&label=tests" alt="tests"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-6e7681?style=flat-square" alt="license: MIT"></a>

<img src="https://img.shields.io/badge/PostgreSQL%2017%20%C2%B7%2019-336791?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL 17 · 19">
<img src="https://img.shields.io/badge/SQLite-0F5C88?style=flat-square&logo=sqlite&logoColor=white" alt="SQLite">
<img src="https://img.shields.io/badge/Python%203.10%2B-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.10+">

**English** · [Español](README.es.md)

[The problem](#-the-problem) &nbsp;·&nbsp;
[What it does](#-what-it-does) &nbsp;·&nbsp;
[Installation](#-installation) &nbsp;·&nbsp;
[Features](#-features) &nbsp;·&nbsp;
[The schemas](#-the-schemas) &nbsp;·&nbsp;
[How it works](#-how-it-works) &nbsp;·&nbsp;
[Limits](#-limits) &nbsp;·&nbsp;
[The group](#-the-group)

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/en/division-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/en/division-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/en/division-dark.svg">
  <img src="docs/img/en/division-light.svg" alt="The relational division step by step. Five suppliers sell something; with two red parts there should be ten pairs, and five are missing. Suppliers 2, 4 and 5 have a gap. The other two, 1 and 3, sell every red part" width="100%">
</picture>

<sub>The relational division, with the data of exercise 1.6. The boxed suppliers are the answer.</sub>

</div>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/problem-dark.svg"><img src="docs/img/icons/problem-light.svg" alt="" width="26" align="absmiddle"></picture> The problem

| <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/check-dark.svg"><img src="docs/img/icons/check-light.svg" alt="" width="36" align="absmiddle"></picture><br>A wrong query also runs | <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/csv-dark.svg"><img src="docs/img/icons/csv-light.svg" alt="" width="36" align="absmiddle"></picture><br>The data can hide it | <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/notes-dark.svg"><img src="docs/img/icons/notes-light.svg" alt="" width="36" align="absmiddle"></picture><br>Algebra stays on paper |
|:---:|:---:|:---:|
| It returns rows and they look fine. Of the 39 that we handed in, four gave the wrong ones. | If nobody earns exactly 100,000, writing `>=` where it says `>` changes nothing. | Our folder is handwritten. There was no way to run it, and three expressions were wrong. |

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/what-dark.svg"><img src="docs/img/icons/what-light.svg" alt="" width="26" align="absmiddle"></picture> What it does

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/en/ways-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/en/ways-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/en/ways-dark.svg">
  <img src="docs/img/en/ways-light.svg" alt="Each of the 39 questions is answered by hand and in SQL, on SQLite and PostgreSQL. Twenty of them, also in relational algebra. The tests check that the rows are the same" width="100%">
</picture>

1. **By hand.** The expected rows were worked out from the data, without looking at the query. They are in [`tests/esperado.py`](tests/esperado.py).
2. **In SQL.** There is [one file for each question](sql), with its statement at the top. The same file runs on SQLite and on PostgreSQL.
3. **In relational algebra.** The solutions of the folder, [written in Python](algebra/unidad4.py) with the same steps and the same names.

None of them uses the others, so a mistake in one shows up as a difference. A repeated row is also a difference.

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

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/features-dark.svg"><img src="docs/img/icons/features-light.svg" alt="" width="26" align="absmiddle"></picture> Features

### What does each exercise answer?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/query-phone-dark.webp">
  <source media="(max-width: 600px)" srcset="docs/img/query-phone-light.webp">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/query-dark.webp">
  <img src="docs/img/query-light.webp" alt="Terminal: consultar.py lists the exercises. Then vuelos/i and proveedores/06 show their statement, their SQL, the rows and the line that says that the relational algebra gives the same" width="100%">
</picture>

`consultar.py` shows the statement, the query, its rows and whether the algebra gives the same. It speaks Spanish, like the exercises. The queries are text files, so you can change one and run it again: if its rows are no longer those of the algebra, it says *DISTINTO de SQL*.

### How do you ask for "every"?

*Suppliers that sell every red part* is a division, and SQL has no operator for it. Seven of the 39 exercises are like this. There are three ways to write them here.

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

### Can the algebra count?

Up to a fixed number, yes. Exercise 2.i asks for the employees certified for exactly three aircraft, and our folder said that it could not be done. Three copies of `Certificados`, with the same employee and three different aircraft, give those who have *at least three*. Taking away those who have *at least four* leaves the exact ones. What it cannot do is look for the largest count, as in 2.h, because that number depends on the data.

The whole folder is [transcribed, with its corrections](doc/unidad-4-algebra-relacional.md), in Spanish.

### And if the data were different?

The tests add a few rows to each schema so that one wrong operator changes the answer:

| Exercise | What is added | What it catches |
|:---:|---|---|
| 2.d | a pilot who earns exactly 100,000 | `>=` instead of `>` |
| 2.c | a second flight from Bonn to Madras | a missing `DISTINCT`  |
| 3.e | a student in two classes of the same teacher | counting students, not enrollments |
| 1.11 | another supplier who charges more | the maximum of everybody |

[`test_casos_borde.py`](tests/test_casos_borde.py) has 33 of them: ties, empty tables, names with accents and two suppliers with the same name.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/csv-dark.svg"><img src="docs/img/icons/csv-light.svg" alt="" width="26" align="absmiddle"></picture> The schemas

They are the four of the guide, drawn in the notation that we used in unit 2. An underlined attribute is the primary key. A thick line means that every element takes part in the relationship, and the arrow with a 1, that it does so only once.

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
| [`algebra/unidad4.py`](algebra/unidad4.py) | The 20 solutions, one function each |
| [`consultar.py`](consultar.py) | The console |

The evaluator works with sets, as in the theory. Rows are never repeated and their order does not matter. Each operation returns another relation, so they can be combined as on paper. The division is written with its definition, `π(R) − π((π(R) × S) − R)`, the one of the animation at the top.

<details>
<summary><b>Commands of consultar.py</b></summary>

| Command | What it shows |
|---|---|
| `py consultar.py` | The 39 exercises, with their statements |
| `py consultar.py vuelos` | All the exercises of a schema: `proveedores`, `vuelos`, `universidad` or `empresa` |
| `py consultar.py vuelos/d` | One exercise |

On Linux, `python3` instead of `py`. It ends with code 1 if the exercise does not exist.

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/limits-dark.svg"><img src="docs/img/icons/limits-light.svg" alt="" width="26" align="absmiddle"></picture> Limits

- **Dividing by nothing.** If no part is red, "every red part" is true for any supplier. Counting finds nobody, the algebra finds those who sell something and the double negation, everybody. The three agree as soon as there is one.
- **Capital letters.** SQLite ignores them in `LIKE` and PostgreSQL does not, so `boeing 737` is a Boeing only in SQLite (2.a, 2.b and 2.e).
- **Two suppliers with the same name.** In 1.11, if both are called Yosemite Sham and sell the same part at the highest price, SQL returns it twice.
- **Two engines.** On MySQL, the quotes of `"from"` and `"to"` need the mode `ANSI_QUOTES`. It was not tried there.
- **Small tables.** They have the rows that each question needs. They say nothing about speed.
- **19 queries without algebra.** Those of the last two schemas, 2.h and 2.j are checked only against the answer by hand.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/dev-dark.svg"><img src="docs/img/icons/dev-light.svg" alt="" width="26" align="absmiddle"></picture> Contributing

```bash
python3 -m pip install -r requirements-test.txt
python3 -m pytest
python3 -m ruff check .
```

That runs the 148 tests of SQLite, in less than a second. With the variable `PG_DSN` they are 221, because the queries also run on PostgreSQL:

```bash
docker run -d --rm --name bd-tests -e POSTGRES_PASSWORD=bd -p 127.0.0.1:55432:5432 postgres:19
PG_DSN=postgresql://postgres:bd@127.0.0.1:55432/postgres python3 -m pytest
```

In PowerShell, write `$env:PG_DSN = "postgresql://…"` first and then `py -m pytest`. Use an empty database: the tests delete and create the schemas `proveedores`, `vuelos`, `universidad` and `empresa`. GitHub Actions runs them with each change, on Linux with PostgreSQL 17 and 19, and on Windows with SQLite.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/report-dark.svg"><img src="docs/img/icons/report-light.svg" alt="" width="26" align="absmiddle"></picture> The group

Group 20 made it for *Bases de Datos* (Databases), Information Systems Engineering, UTN Facultad Regional Resistencia, 2026. We are Ulises Benjamín Aguirre, Gustavo Félix Fernández Calvi, Lautaro Adrián Gómez Basto, Guillermo Claudio Emmanuel Husak, José Andrés Markiewicz and [Braian Leonel Wolkowyski](https://github.com/wolkowyski).

What we handed in is in [`entrega-2026/`](entrega-2026), untouched and in Spanish: [unit 2, entity-relationship model](entrega-2026/Carpeta%20TP%20Unidad%202%20-%20Modelo%20entidad-relaci%C3%B3n.pdf), [unit 4, relational algebra](entrega-2026/Carpeta%20TP%20Unidad%204%20-%20%C3%81lgebra%20relacional.pdf) and [unit 5, SQL](entrega-2026/Carpeta%20TP%20Unidad%205%20-%20SQL.pdf). [What changed since then](docs/changes-since-the-delivery.md) has its own page.

<details>
<summary><b>The eight diagrams of unit 2</b></summary>

| No. | Domain | What it shows |
|:---:|---|---|
| 1 | University | A relationship among three entities, *Dicta*, in three versions |
| 2 | Company | Employees who supervise other employees, customers and projects |
| 3 | Sales | Orders and products, with the quantity in the relationship |
| 4 | Car dealer | A payment that does not exist without its sale: a weak entity |
| 5 | Hospital | Doctors, nurses and administrative staff, as kinds of staff |
| 6 | Faculty | Teachers, courses and faculties, with undergraduate and postgraduate courses |
| 7 | Faculty | The same, with students and exams |
| 10 | Streaming | Users, plans, devices and content; films and series, and the episodes of a series |

<img src="docs/img/der-5-hospital.png" alt="Diagram 5 of the delivery: the staff of a hospital, with doctors, nurses and administrative staff, and their relationships with the patients" width="100%">

<img src="docs/img/der-10-streaming.png" alt="Diagram 10 of the delivery: a streaming platform, with users, lists, plans, devices, content, films, series and episodes" width="100%">

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/license-dark.svg"><img src="docs/img/icons/license-light.svg" alt="" width="26" align="absmiddle"></picture> License

[MIT](LICENSE) © 2026 the six members of Group 20. It does not cover the [SQL guide](doc/consigna/Guia_TP_SQL.pdf), which belongs to the course. The schemas and the statements come from chapters 4 and 5 of *Database Management Systems*, by Ramakrishnan and Gehrke. The sample data is ours.
