# What changed since the delivery

[`entrega-2026/`](../entrega-2026) has the three folders as Group 20 handed them in, and the tag [`entrega-2026`](https://github.com/wolkowyski/bases-de-datos-sql/tree/entrega-2026) points to them. This page lists what is different in the rest of the repo.

## The SQL queries

34 of the 39 queries in [`sql/`](../sql) are the ones of the folder, letter by letter except for comments and spaces. Four gave a wrong answer and one ran only on PostgreSQL. Each of those files says it at the top.

| Exercise | What was handed in | Now |
|---|---|---|
| [1.9](../sql/proveedores/consultas/09.sql) | Each pair of suppliers came out once for every part where the first one charges more: 29 rows instead of 17 | `SELECT DISTINCT` |
| [2.c](../sql/vuelos/consultas/c.sql) | `V.from` and `V.to` without quotes. They are reserved words: PostgreSQL accepts them after the dot, SQLite does not | `V."from"` and `V."to"`. The route is in the `WHERE` and the range in the `ON`; they were the other way round, with the same result |
| [2.d](../sql/vuelos/consultas/d.sql) | It listed every pilot with every flight. The question is which flights can be flown by *each* well-paid pilot | A division, as the group had solved it in relational algebra. Only employees with a certification are pilots |
| [3.d](../sql/universidad/consultas/d.sql) | It listed whoever teaches a class, without checking that they teach in *every* room | A division, with `NOT EXISTS (… EXCEPT …)` |
| [4.a](../sql/empresa/consultas/a.sql) | The subqueries returned `W.did`, so ids of employees were compared with ids of departments. With the sample data, no rows | `W.eid` |

In 3.h the Spanish of the guide can be read in two ways. We kept the reading of the group: how many classes each teacher gives in room R128. The book (exercise 5.1.9) asks for those who teach *only* there.

## The relational algebra

The folder is handwritten, and its transcription is in [`doc/unidad-4-algebra-relacional.md`](../doc/unidad-4-algebra-relacional.md), in Spanish. It uses the names and the values of the SQL guide, so that both units can be compared.

| Exercise | What was handed in | Now |
|---|---|---|
| 3.4 | `π(C ∩ D)`: it compared whole rows, and a red part is never equal to a green one. Always empty | The projection goes before the intersection |
| 3.11 | All the parts of the supplier, not only the most expensive ones | Those that no other one exceeds in price |
| 5.4 | It divided by all the employees with a high salary. One who is not a pilot is enough to leave it empty | It divides by the pilots |
| 3.7 | Missing: the one with that number solves 3.8 | Added |
| 5.9 | «It cannot be done» | Added: counting up to a fixed number can be done |

## What was added

The delivery had no schemas in SQL and no data. These parts are new: the four `esquema.sql` and `datos.sql`, the evaluator in [`algebra/`](../algebra), the console and the tests.
