<div align="center">

<img src="docs/img/logo.svg" alt="Logo: el signo de la división hecho con las formas de un diagrama entidad-relación. La barra es una entidad llamada SQL y los dos puntos son sus atributos" width="170">

# Bases de Datos: SQL y álgebra

**39 consultas SQL que dan el resultado calculado a mano, en SQLite y en PostgreSQL.**

Los trabajos prácticos de una materia, hechos para correr: modelo entidad-relación, álgebra relacional y SQL.<br>Veinte de las consultas están resueltas también en álgebra relacional, con un evaluador escrito en Python.

<a href="#-instalación"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/es/download-windows-dark.svg"><img src="docs/img/es/download-windows-light.svg" alt="Instalar en Windows" height="46"></picture></a>
<a href="#-instalación"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/es/download-linux-dark.svg"><img src="docs/img/es/download-linux-light.svg" alt="Instalar en Linux" height="46"></picture></a>

<a href="https://github.com/wolkowyski/bases-de-datos-sql/actions/workflows/tests.yml"><img src="https://img.shields.io/github/actions/workflow/status/wolkowyski/bases-de-datos-sql/tests.yml?branch=main&style=flat-square&label=tests" alt="tests"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/licencia-MIT-6e7681?style=flat-square" alt="licencia: MIT"></a>

<img src="https://img.shields.io/badge/PostgreSQL%2017%20%C2%B7%2019-336791?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL 17 · 19">
<img src="https://img.shields.io/badge/SQLite-0F5C88?style=flat-square&logo=sqlite&logoColor=white" alt="SQLite">
<img src="https://img.shields.io/badge/Python%203.10%2B-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.10+">

[English](README.md) · **Español**

[El problema](#-el-problema) &nbsp;·&nbsp;
[Qué hace](#-qué-hace) &nbsp;·&nbsp;
[Instalación](#-instalación) &nbsp;·&nbsp;
[Funciones](#-funciones) &nbsp;·&nbsp;
[Los esquemas](#-los-esquemas) &nbsp;·&nbsp;
[Cómo funciona](#-cómo-funciona) &nbsp;·&nbsp;
[Límites](#-límites) &nbsp;·&nbsp;
[El grupo](#-el-grupo)

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/es/division-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/es/division-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/es/division-dark.svg">
  <img src="docs/img/es/division-light.svg" alt="La división relacional paso a paso. Cinco proveedores venden algo; con dos partes rojas tendría que haber diez pares, y faltan cinco. A los proveedores 2, 4 y 5 les falta alguno. Los otros dos, 1 y 3, venden todas las partes rojas" width="100%">
</picture>

<sub>La división relacional, con los datos del ejercicio 1.6. Los proveedores recuadrados son la respuesta.</sub>

</div>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/problem-dark.svg"><img src="docs/img/icons/problem-light.svg" alt="" width="26" align="absmiddle"></picture> El problema

| <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/check-dark.svg"><img src="docs/img/icons/check-light.svg" alt="" width="36" align="absmiddle"></picture><br>Una consulta mal hecha también corre | <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/csv-dark.svg"><img src="docs/img/icons/csv-light.svg" alt="" width="36" align="absmiddle"></picture><br>Los datos lo pueden tapar | <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/notes-dark.svg"><img src="docs/img/icons/notes-light.svg" alt="" width="36" align="absmiddle"></picture><br>El álgebra queda en el papel |
|:---:|:---:|:---:|
| Devuelve filas y parecen bien. De las 39 que entregamos, cuatro daban mal. | Si nadie gana justo 100.000, escribir `>=` donde va `>` no cambia nada. | Nuestra carpeta está escrita a mano. No se podía correr, y tres ejercicios estaban mal. |

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/what-dark.svg"><img src="docs/img/icons/what-light.svg" alt="" width="26" align="absmiddle"></picture> Qué hace

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/es/ways-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/es/ways-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/es/ways-dark.svg">
  <img src="docs/img/es/ways-light.svg" alt="Cada una de las 39 preguntas se responde a mano y en SQL, en SQLite y en PostgreSQL. Veinte, además, en álgebra relacional. Los tests comprueban que las filas sean las mismas" width="100%">
</picture>

1. **A mano.** Las filas esperadas se calcularon con los datos, sin mirar la consulta. Están en [`tests/esperado.py`](tests/esperado.py).
2. **En SQL.** Hay [un archivo por pregunta](sql), con el enunciado arriba. El mismo archivo corre en SQLite y en PostgreSQL.
3. **En álgebra relacional.** Las soluciones de la carpeta, [escritas en Python](algebra/unidad4.py) con los mismos pasos y los mismos nombres.

Ninguno usa a los otros, así que un error en uno aparece como una diferencia. Una fila repetida también es una diferencia.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/install-dark.svg"><img src="docs/img/icons/install-light.svg" alt="" width="26" align="absmiddle"></picture> Instalación

Solo hace falta [Python](https://www.python.org/downloads/) 3.10 o más nuevo. SQLite viene incluido.

<details open>
<summary><b>Windows</b></summary>

```powershell
git clone https://github.com/wolkowyski/bases-de-datos-sql.git
cd bases-de-datos-sql
py consultar.py proveedores/06
```

Sin Git, [descargá el ZIP](https://github.com/wolkowyski/bases-de-datos-sql/archive/refs/heads/main.zip), descomprimilo y abrí una terminal en su carpeta.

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
<summary><b>En PostgreSQL, con Docker</b></summary>

Los comandos son iguales en los dos sistemas. El último abre una consola para escribir tus propias consultas.

```bash
docker run -d --rm --name bd -e POSTGRES_PASSWORD=bd postgres:19
docker cp sql bd:/sql
docker exec bd psql -U postgres -f /sql/proveedores/esquema.sql -f /sql/proveedores/datos.sql
docker exec bd psql -U postgres -f /sql/proveedores/consultas/06.sql
docker exec -it bd psql -U postgres
```

`docker stop bd` la apaga y la borra.

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/features-dark.svg"><img src="docs/img/icons/features-light.svg" alt="" width="26" align="absmiddle"></picture> Funciones

### ¿Qué responde cada ejercicio?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/query-phone-dark.webp">
  <source media="(max-width: 600px)" srcset="docs/img/query-phone-light.webp">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/query-dark.webp">
  <img src="docs/img/query-light.webp" alt="Terminal: consultar.py lista los ejercicios. Después, vuelos/i y proveedores/06 muestran su enunciado, su SQL, las filas y la línea que dice que el álgebra relacional da lo mismo" width="100%">
</picture>

`consultar.py` muestra el enunciado, la consulta, sus filas y si el álgebra da lo mismo. Las consultas son archivos de texto, así que podés cambiar una y volver a correrla: si sus filas ya no son las del álgebra, dice *DISTINTO de SQL*.

### ¿Cómo se pide «todos»?

*Proveedores que venden todas las partes rojas* es una división, y SQL no tiene un operador para eso. Siete de los 39 ejercicios son así. Acá hay tres formas de escribirlos.

**Contando.** El proveedor vende tantas partes rojas como hay:

```sql
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja'
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (SELECT COUNT(*) FROM Parts WHERE color = 'roja');
```

**Con una doble negación.** No hay una parte roja que el proveedor no venda:

```sql
SELECT p.sid
FROM Proveedores p
WHERE NOT EXISTS (
    SELECT pt.pid FROM Parts pt WHERE pt.color = 'roja'
    EXCEPT
    SELECT c.pid FROM Catalog c WHERE c.sid = p.sid
);
```

**En álgebra relacional,** donde la división sí existe. Este es el evaluador del repo:

```python
>>> import motor
>>> db = motor.relations(motor.sqlite_connection("proveedores"))
>>> red = db["Parts"].select(lambda p: p.color == "roja").project("pid")
>>> db["Catalog"].project("sid", "pid") / red
Relation(('sid',), [(1,), (3,)])
```

### ¿El álgebra puede contar?

Hasta un número fijo, sí. El ejercicio 2.i pide los empleados certificados para exactamente tres aviones, y nuestra carpeta decía que no se podía. Tres copias de `Certificados`, con el mismo empleado y tres aviones distintos, dan los que tienen *al menos tres*. Si se sacan los que tienen *al menos cuatro*, quedan los exactos. Lo que no puede es buscar la cantidad más grande, como en el 2.h, porque ese número depende de los datos.

La carpeta entera está [transcripta, con sus correcciones](doc/unidad-4-algebra-relacional.md).

### ¿Y si los datos fueran otros?

Los tests agregan unas filas a cada esquema para que un solo operador mal puesto cambie el resultado:

| Ejercicio | Qué se agrega | Qué error descubre |
|:---:|---|---|
| 2.d | un piloto que gana exactamente 100.000 | `>=` en lugar de `>` |
| 2.c | un segundo vuelo de Bonn a Madras | un `DISTINCT` que falta |
| 3.e | un alumno en dos clases del mismo profesor | contar alumnos y no inscripciones |
| 1.11 | otro proveedor que cobra más | el máximo de todos |

En [`test_casos_borde.py`](tests/test_casos_borde.py) hay 33: empates, tablas vacías, nombres con tilde y dos proveedores que se llaman igual.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/csv-dark.svg"><img src="docs/img/icons/csv-light.svg" alt="" width="26" align="absmiddle"></picture> Los esquemas

Son los cuatro de la guía, dibujados con la notación que usamos en la unidad 2. Un atributo subrayado es la clave primaria. Una línea gruesa quiere decir que todos los elementos participan del vínculo, y la flecha con un 1, que lo hacen una sola vez.

<details open>
<summary><b>Proveedores y partes</b></summary>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/er-proveedores-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/er-proveedores-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/er-proveedores-dark.svg">
  <img src="docs/img/er-proveedores-light.svg" alt="Proveedores y Parts se vinculan por Catalog, de muchos a muchos, con el atributo cost" width="100%">
</picture>

Un vínculo de muchos a muchos con un atributo, el precio. Por eso `Catalog` es una tabla propia y su clave es el par.

`Proveedores(`<ins>`sid`</ins>`, sname, address)` · `Parts(`<ins>`pid`</ins>`, pname, color)` · `Catalog(`<ins>`sid, pid`</ins>`, cost)`

[`esquema.sql`](sql/proveedores/esquema.sql) · [`datos.sql`](sql/proveedores/datos.sql) · [consultas](sql/proveedores/consultas)

</details>

<details>
<summary><b>Vuelos y pilotos</b></summary>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/er-vuelos-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/er-vuelos-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/er-vuelos-dark.svg">
  <img src="docs/img/er-vuelos-light.svg" alt="Empleados y Avión se vinculan por Certificados, de muchos a muchos. Vuelos está solo" width="100%">
</picture>

`Vuelos` no tiene ningún vínculo con el resto. Las consultas lo relacionan comparando la distancia con la autonomía del avión. Un piloto es un empleado con al menos una certificación. La tabla `Avión` lleva tilde, como en la guía, y anda en los dos motores.

`Vuelos(`<ins>`flno`</ins>`, from, to, distance, departs, arrives)` · `Avión(`<ins>`aid`</ins>`, aname, cruisingrange)` · `Empleados(`<ins>`eid`</ins>`, ename, salary)` · `Certificados(`<ins>`eid, aid`</ins>`)`

[`esquema.sql`](sql/vuelos/esquema.sql) · [`datos.sql`](sql/vuelos/datos.sql) · [consultas](sql/vuelos/consultas)

</details>

<details>
<summary><b>Estudiantes y clases</b></summary>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/er-universidad-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/er-universidad-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/er-universidad-dark.svg">
  <img src="docs/img/er-universidad-light.svg" alt="Student y Class se vinculan por Inscripto, de muchos a muchos. Cada Class tiene exactamente un Faculty, por Dicta" width="100%">
</picture>

Cada clase tiene siempre un profesor, así que `Dicta` no necesita una tabla: es la columna `fid` de `Class`.

`Student(`<ins>`snum`</ins>`, sname, major, level, age)` · `Class(`<ins>`name`</ins>`, meets_at, room, fid)` · `Inscripto(`<ins>`snum, cname`</ins>`)` · `Faculty(`<ins>`fid`</ins>`, fname, deptid)`

[`esquema.sql`](sql/universidad/esquema.sql) · [`datos.sql`](sql/universidad/datos.sql) · [consultas](sql/universidad/consultas)

</details>

<details>
<summary><b>Empleados y departamentos</b></summary>

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/er-empresa-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/er-empresa-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/er-empresa-dark.svg">
  <img src="docs/img/er-empresa-light.svg" alt="Emp y Dept se vinculan por Works, de muchos a muchos, con el atributo pct_time, y por Gerencia: cada Dept tiene exactamente un gerente" width="100%">
</picture>

Dos vínculos entre las mismas entidades. Trabajar en un departamento es de muchos a muchos, con un porcentaje del tiempo. En cambio, cada departamento tiene un solo gerente, en la columna `managerid`.

`Emp(`<ins>`eid`</ins>`, ename, age, salary)` · `Works(`<ins>`eid, did`</ins>`, pct_time)` · `Dept(`<ins>`did`</ins>`, dname, budget, managerid)`

[`esquema.sql`](sql/empresa/esquema.sql) · [`datos.sql`](sql/empresa/datos.sql) · [consultas](sql/empresa/consultas)

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/how-dark.svg"><img src="docs/img/icons/how-light.svg" alt="" width="26" align="absmiddle"></picture> Cómo funciona

| Archivo | Qué hace |
|---|---|
| [`motor.py`](motor.py) | Carga un esquema con sus datos en SQLite, en memoria, y corre una consulta |
| [`algebra/relacional.py`](algebra/relacional.py) | El evaluador: una relación es un conjunto de tuplas con atributos que tienen nombre, y σ, π, ρ, ⋈, ×, ∪, ∩, − y ÷ son sus operaciones |
| [`algebra/unidad4.py`](algebra/unidad4.py) | Las 20 soluciones, una función cada una |
| [`consultar.py`](consultar.py) | La consola |

El evaluador trabaja con conjuntos, como en la teoría. Las filas nunca se repiten y su orden no importa. Cada operación devuelve otra relación, así que se combinan como en el papel. La división está escrita con su definición, `π(R) − π((π(R) × S) − R)`, la de la animación de arriba.

<details>
<summary><b>Comandos de consultar.py</b></summary>

| Comando | Qué muestra |
|---|---|
| `py consultar.py` | Los 39 ejercicios, con sus enunciados |
| `py consultar.py vuelos` | Todos los ejercicios de un esquema: `proveedores`, `vuelos`, `universidad` o `empresa` |
| `py consultar.py vuelos/d` | Un ejercicio |

En Linux, `python3` en lugar de `py`. Termina con código 1 si el ejercicio no existe.

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/limits-dark.svg"><img src="docs/img/icons/limits-light.svg" alt="" width="26" align="absmiddle"></picture> Límites

- **Dividir por nada.** Si ninguna parte es roja, «todas las partes rojas» se cumple para cualquier proveedor. Contando no aparece nadie, el álgebra encuentra a los que venden algo y la doble negación, a todos. Los tres coinciden en cuanto hay una.
- **Mayúsculas.** SQLite no las distingue en `LIKE` y PostgreSQL sí, así que `boeing 737` es un Boeing solo en SQLite (2.a, 2.b y 2.e).
- **Dos proveedores con el mismo nombre.** En el 1.11, si los dos se llaman Yosemite Sham y venden la misma parte al precio más alto, SQL la devuelve dos veces.
- **Dos motores.** En MySQL, las comillas de `"from"` y `"to"` necesitan el modo `ANSI_QUOTES`. No se probó ahí.
- **Tablas chicas.** Tienen las filas que cada pregunta necesita. No dicen nada sobre la velocidad.
- **19 consultas sin álgebra.** Las de los dos últimos esquemas, la 2.h y la 2.j se comparan solo con el resultado a mano.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/dev-dark.svg"><img src="docs/img/icons/dev-light.svg" alt="" width="26" align="absmiddle"></picture> Contribuir

```bash
python3 -m pip install -r requirements-test.txt
python3 -m pytest
python3 -m ruff check .
```

Eso corre las 148 pruebas de SQLite, en menos de un segundo. Con la variable `PG_DSN` son 221, porque las consultas corren también en PostgreSQL:

```bash
docker run -d --rm --name bd-tests -e POSTGRES_PASSWORD=bd -p 127.0.0.1:55432:5432 postgres:19
PG_DSN=postgresql://postgres:bd@127.0.0.1:55432/postgres python3 -m pytest
```

En PowerShell, escribí antes `$env:PG_DSN = "postgresql://…"` y después `py -m pytest`. Usá una base vacía: las pruebas borran y crean los esquemas `proveedores`, `vuelos`, `universidad` y `empresa`. GitHub Actions las corre con cada cambio, en Linux con PostgreSQL 17 y 19, y en Windows con SQLite.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/report-dark.svg"><img src="docs/img/icons/report-light.svg" alt="" width="26" align="absmiddle"></picture> El grupo

Lo hizo el Grupo 20 para *Bases de Datos*, Ingeniería en Sistemas de Información, UTN Facultad Regional Resistencia, 2026. Somos Ulises Benjamín Aguirre, Gustavo Félix Fernández Calvi, Lautaro Adrián Gómez Basto, Guillermo Claudio Emmanuel Husak, José Andrés Markiewicz y [Braian Leonel Wolkowyski](https://github.com/wolkowyski).

Lo que entregamos está en [`entrega-2026/`](entrega-2026), sin tocar: [unidad 2, modelo entidad-relación](entrega-2026/Carpeta%20TP%20Unidad%202%20-%20Modelo%20entidad-relaci%C3%B3n.pdf), [unidad 4, álgebra relacional](entrega-2026/Carpeta%20TP%20Unidad%204%20-%20%C3%81lgebra%20relacional.pdf) y [unidad 5, SQL](entrega-2026/Carpeta%20TP%20Unidad%205%20-%20SQL.pdf). [Lo que cambió desde entonces](docs/changes-since-the-delivery.md) tiene su propia página, en inglés.

<details>
<summary><b>Los ocho diagramas de la unidad 2</b></summary>

| N.º | Tema | Qué muestra |
|:---:|---|---|
| 1 | Universidad | Un vínculo entre tres entidades, *Dicta*, en tres versiones |
| 2 | Empresa | Empleados que supervisan a otros empleados, clientes y proyectos |
| 3 | Ventas | Pedidos y productos, con la cantidad en el vínculo |
| 4 | Concesionaria | Un pago que no existe sin su venta: una entidad débil |
| 5 | Hospital | Doctores, enfermeros y administrativos, como tipos de personal |
| 6 | Facultad | Profesores, cursos y facultades, con cursos de grado y de posgrado |
| 7 | Facultad | El mismo, con estudiantes y evaluaciones |
| 10 | Streaming | Usuarios, planes, dispositivos y contenidos; películas y series, y los episodios de una serie |

<img src="docs/img/der-5-hospital.png" alt="Diagrama 5 de la entrega: el personal de un hospital, con doctores, enfermeros y administrativos, y sus vínculos con los pacientes" width="100%">

<img src="docs/img/der-10-streaming.png" alt="Diagrama 10 de la entrega: una plataforma de streaming, con usuarios, listas, planes, dispositivos, contenidos, películas, series y episodios" width="100%">

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/license-dark.svg"><img src="docs/img/icons/license-light.svg" alt="" width="26" align="absmiddle"></picture> Licencia

[MIT](LICENSE) © 2026 los seis integrantes del Grupo 20. No alcanza a la [guía de SQL](doc/consigna/Guia_TP_SQL.pdf), que es de la cátedra. Los esquemas y los enunciados vienen de los capítulos 4 y 5 de *Sistemas de Gestión de Bases de Datos*, de Ramakrishnan y Gehrke. Los datos de prueba son nuestros.
