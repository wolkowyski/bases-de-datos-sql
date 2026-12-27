<div align="center">

<img src="docs/img/logo.svg" alt="Logo: una base de datos que dice SQL y, alrededor, seis fichas con los símbolos del álgebra relacional: proyección, selección, renombre, reunión, unión e intersección" width="170">

# Bases de Datos: trabajos prácticos resueltos

**Las guías de seis unidades, resueltas y explicadas: 18 modelos entidad-relación, álgebra relacional y 75 consultas SQL.**

Cada unidad tiene su página. Las consultas y las tablas corren en SQLite y en PostgreSQL,<br>y el álgebra relacional, en un evaluador escrito en Python.

<a href="#-instalación"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/es/download-windows-dark.svg"><img src="docs/img/es/download-windows-light.svg" alt="Instalar en Windows" height="46"></picture></a>
<a href="#-instalación"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/es/download-linux-dark.svg"><img src="docs/img/es/download-linux-light.svg" alt="Instalar en Linux" height="46"></picture></a>

<a href="https://github.com/wolkowyski/bases-de-datos-sql/actions/workflows/tests.yml"><img src="https://img.shields.io/github/actions/workflow/status/wolkowyski/bases-de-datos-sql/tests.yml?branch=main&style=flat-square&label=tests" alt="tests"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/licencia-MIT-6e7681?style=flat-square" alt="licencia: MIT"></a>

<img src="https://img.shields.io/badge/PostgreSQL%2017%20%C2%B7%2019-336791?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL 17 · 19">
<img src="https://img.shields.io/badge/SQLite-0F5C88?style=flat-square&logo=sqlite&logoColor=white" alt="SQLite">
<img src="https://img.shields.io/badge/Python%203.10%2B-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.10+">

[English](README.md) · **Español**

[Qué hay](#-qué-hay) &nbsp;·&nbsp;
[Instalación](#-instalación) &nbsp;·&nbsp;
[Las unidades](#-las-unidades) &nbsp;·&nbsp;
[Los esquemas](#-los-esquemas) &nbsp;·&nbsp;
[Cómo funciona](#-cómo-funciona) &nbsp;·&nbsp;
[Preguntas](#-preguntas) &nbsp;·&nbsp;
[Contribuir](#-contribuir) &nbsp;·&nbsp;
[El grupo](#-el-grupo)

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/es/division-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/es/division-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/es/division-dark.svg">
  <img src="docs/img/es/division-light.svg" alt="La división relacional paso a paso. Cinco proveedores venden algo; con dos partes rojas tendría que haber diez pares, y faltan cinco. A los proveedores 2, 4 y 5 les falta alguno. Los otros dos, 1 y 3, venden todas las partes rojas" width="100%">
</picture>

<sub>La división relacional, con los datos del ejercicio 1.6. Los proveedores 1 y 3 tienen todos los pares: son la respuesta.</sub>

</div>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/what-dark.svg"><img src="docs/img/icons/what-light.svg" alt="" width="26" align="absmiddle"></picture> Qué hay

| Unidad | Tema | Qué tiene |
|:---:|---|---|
| 1 | [Introducción a las bases de datos](docs/unidad-1-introduccion.md) | 9 preguntas: los niveles de una base, las capas de un SGBD y las transacciones |
| 2 | [Modelo entidad-relación](docs/unidad-2-modelo-entidad-relacion.md) | 18 escenarios con su diagrama, cómo se lee y sus tablas en SQL |
| 3 | [El modelo relacional](docs/unidad-3-modelo-relacional.md) | 8 ejercicios sobre claves, las reglas para pasar de un diagrama a las tablas, y la [normalización](docs/unidad-3-normalizacion.md) en cuatro ejemplos |
| 4 | [Álgebra relacional](docs/unidad-4-algebra-relacional.md) | 36 ejercicios paso a paso, con el resultado de cada expresión |
| 5 | [SQL](docs/unidad-5-sql.md) | 39 consultas, cada una con cómo se piensa y sus filas |
| 6 | [Almacenamiento y acceso a los datos](docs/unidad-6-almacenamiento.md) | 12 preguntas: discos, archivos e índices |
| + | [Práctica](docs/practica.md) | 36 ejercicios más sobre cuatro bases nuevas, en SQL y en álgebra |

Tres de las unidades se cruzan en los mismos datos. Este es el ejercicio 1.1, del diagrama a la respuesta:

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/es/units-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/es/units-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/es/units-dark.svg">
  <img src="docs/img/es/units-light.svg" alt="Qué proveedores venden alguna parte roja, en las tres unidades: el diagrama con Proveedores, Catalog y Parts; cuatro pasos de álgebra relacional; y la consulta SQL. La respuesta es Big Red Tool, Perfunctory Parts y Yosemite Sham" width="100%">
</picture>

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

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/features-dark.svg"><img src="docs/img/icons/features-light.svg" alt="" width="26" align="absmiddle"></picture> Las unidades

### Unidad 2: ¿cómo se modela un escenario?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/unidad-2/der-5-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="docs/img/unidad-2/der-5-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/unidad-2/der-5-dark.svg">
  <img src="docs/img/unidad-2/der-5-light.svg" alt="Diagrama de un hospital: doctores, enfermeros y administrativos son tipos de personal, y cada uno tiene su vínculo con los pacientes" width="100%">
</picture>

Las entidades van en azul, los vínculos en rojo y las jerarquías en verde. Una línea gruesa quiere decir que participan todos los elementos, y la flecha con un 1, que lo hacen una sola vez: a cada paciente lo registra exactamente un administrativo.

| Página | Escenarios |
|---|---|
| **[Los trabajos prácticos](docs/unidad-2-modelo-entidad-relacion.md)** | [Universidad](docs/unidad-2-modelo-entidad-relacion.md#1-universidad) · [Empresa](docs/unidad-2-modelo-entidad-relacion.md#2-empresa) · [Ventas](docs/unidad-2-modelo-entidad-relacion.md#3-ventas) · [Concesionaria](docs/unidad-2-modelo-entidad-relacion.md#4-concesionaria) · [Hospital](docs/unidad-2-modelo-entidad-relacion.md#5-hospital) · [Facultad](docs/unidad-2-modelo-entidad-relacion.md#6-facultad) · [Facultad con evaluaciones](docs/unidad-2-modelo-entidad-relacion.md#7-facultad-con-evaluaciones) · [Streaming](docs/unidad-2-modelo-entidad-relacion.md#10-plataforma-de-streaming) |
| **[La guía](docs/unidad-2-guia.md)** | [Quién dicta qué](docs/unidad-2-guia.md#2-quién-dicta-qué) · [Proyectos de investigación](docs/unidad-2-guia.md#3-proyectos-de-investigación) · [Empleados e hijos](docs/unidad-2-guia.md#4-empleados-departamentos-e-hijos) · [Discográfica](docs/unidad-2-guia.md#5-una-discográfica) · [Aeropuerto](docs/unidad-2-guia.md#6-el-aeropuerto) · [Farmacias](docs/unidad-2-guia.md#7-farmacias) · [Galería de arte](docs/unidad-2-guia.md#8-una-galería-de-arte) |
| **[Más grandes](docs/unidad-2-mas-escenarios.md)** | [Librería por internet](docs/unidad-2-mas-escenarios.md#una-librería-por-internet) · [Consorcios](docs/unidad-2-mas-escenarios.md#una-administradora-de-consorcios) · [ONG](docs/unidad-2-mas-escenarios.md#organizaciones-no-gubernamentales) |

Cada escenario termina en [un archivo SQL](sql/modelos) que crea sus tablas. Las pruebas comprueban que rechacen lo que el escenario no permite, como pagar con la tarjeta de otro.

### Unidad 4: ¿cómo se pide «todos»?

*Proveedores que venden todas las partes rojas* es una división, y SQL no tiene un operador para eso. Varios ejercicios son así. Acá hay tres formas de escribirlos.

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

La animación de arriba sigue esa división paso a paso. En la página de la unidad están [los demás ejercicios](docs/unidad-4-algebra-relacional.md), y también lo que el álgebra no puede hacer: sumar una columna o buscar quién está certificado para más aviones.

### Unidad 5: ¿qué responde cada consulta?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="docs/img/query-phone-dark.webp">
  <source media="(max-width: 600px)" srcset="docs/img/query-phone-light.webp">
  <source media="(prefers-color-scheme: dark)" srcset="docs/img/query-dark.webp">
  <img src="docs/img/query-light.webp" alt="Terminal: consultar.py lista los ejercicios. Después, vuelos/i y proveedores/06 muestran su enunciado, su SQL, las filas y la línea que dice que el álgebra relacional da lo mismo" width="100%">
</picture>

`consultar.py` muestra el enunciado, la consulta y sus filas. La mitad de los ejercicios está resuelta también en álgebra relacional, y dice si las dos dan lo mismo. Todas están explicadas en la [unidad 5](docs/unidad-5-sql.md) o en la [práctica](docs/practica.md).

### ¿Dónde está el SQL?

Cada consulta y cada modelo es un archivo de texto que podés abrir, cambiar y volver a correr:

| Carpeta | Qué tiene |
|---|---|
| `sql/<esquema>/consultas/` | 75 archivos, uno por consulta, con su enunciado arriba |
| `sql/<esquema>/esquema.sql` y `datos.sql` | Las tablas y los datos de prueba de los ocho esquemas |
| [`sql/modelos/`](sql/modelos) | 24 archivos: las tablas de los escenarios de las unidades 2 y 3, y los cuatro ejemplos de normalización |

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/csv-dark.svg"><img src="docs/img/icons/csv-light.svg" alt="" width="26" align="absmiddle"></picture> Los esquemas

Los cuatro de la guía de SQL, con la misma notación que la unidad 2. Cada uno trae sus datos de prueba, elegidos para que todas las preguntas tengan una respuesta que valga la pena mirar. [Los cuatro de la práctica](docs/practica.md) están en su página.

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
| [`algebra/unidad4.py`](algebra/unidad4.py), [`practica.py`](algebra/practica.py) | Las soluciones, una función cada una |
| [`consultar.py`](consultar.py) | La consola |

El evaluador trabaja con conjuntos, como en la teoría. Las filas nunca se repiten y su orden no importa. Cada operación devuelve otra relación, así que se pueden combinar. La división está escrita con su definición, `π(R) − π((π(R) × S) − R)`, la de la animación de arriba.

<details>
<summary><b>Comandos de consultar.py</b></summary>

| Comando | Qué muestra |
|---|---|
| `py consultar.py` | Los 75 ejercicios, con sus enunciados |
| `py consultar.py vuelos` | Todos los ejercicios de un esquema: `proveedores`, `vuelos`, `universidad`, `empresa`, `musica`, `futbol`, `facturacion` o `rrhh` |
| `py consultar.py vuelos/d` | Un ejercicio |

En Linux, `python3` en lugar de `py`. Termina con código 1 si el ejercicio no existe.

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/questions-dark.svg"><img src="docs/img/icons/questions-light.svg" alt="" width="26" align="absmiddle"></picture> Preguntas

<details>
<summary><b>¿Puedo probar con otros datos?</b></summary>

Sí. Cambiá el `datos.sql` de un esquema y volvé a correr `consultar.py`: carga todo de nuevo cada vez.

</details>

<details>
<summary><b>¿Los dos motores dan siempre lo mismo?</b></summary>

Con los datos del repo, sí. Hay una diferencia para tener en cuenta: `LIKE` no distingue mayúsculas en SQLite y en PostgreSQL sí, así que un avión llamado `boeing 737`, en minúscula, sería un Boeing solo en SQLite.

</details>

<details>
<summary><b>¿Corre en MySQL?</b></summary>

No se probó. Las comillas de `"from"` y `"to"` necesitarían el modo `ANSI_QUOTES`.

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/dev-dark.svg"><img src="docs/img/icons/dev-light.svg" alt="" width="26" align="absmiddle"></picture> Contribuir

```bash
python3 -m pip install -r requirements-test.txt
python3 -m pytest
python3 -m ruff check .
```

Eso corre las 464 pruebas de SQLite, en menos de un segundo: los resultados de cada ejercicio, casos borde como empates y tablas vacías, las restricciones de los modelos, y que las páginas muestren lo que da el código. Con la variable `PG_DSN` son 675, porque el SQL corre también en PostgreSQL:

```bash
docker run -d --rm --name bd-tests -e POSTGRES_PASSWORD=bd -p 127.0.0.1:55432:5432 postgres:19
PG_DSN=postgresql://postgres:bd@127.0.0.1:55432/postgres python3 -m pytest
```

En PowerShell, escribí antes `$env:PG_DSN = "postgresql://…"` y después `py -m pytest`. Usá una base vacía: las pruebas borran y crean un esquema con el nombre de cada carpeta de `sql/`. GitHub Actions las corre con cada cambio, en Linux con PostgreSQL 17 y 19, y en Windows con SQLite.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/report-dark.svg"><img src="docs/img/icons/report-light.svg" alt="" width="26" align="absmiddle"></picture> El grupo

El Grupo 20 hizo los trabajos prácticos de las unidades 2, 4 y 5 para *Bases de Datos*, Ingeniería en Sistemas de Información, UTN Facultad Regional Resistencia, 2026. Somos Ulises Benjamín Aguirre, Gustavo Félix Fernández Calvi, Lautaro Adrián Gómez Basto, Guillermo Claudio Emmanuel Husak, José Andrés Markiewicz y [Braian Leonel Wolkowyski](https://github.com/wolkowyski), que sumó después las demás guías y la práctica.

## <picture><source media="(prefers-color-scheme: dark)" srcset="docs/img/icons/license-dark.svg"><img src="docs/img/icons/license-light.svg" alt="" width="26" align="absmiddle"></picture> Licencia

[MIT](LICENSE) © 2026 los seis integrantes del Grupo 20. No alcanza a la [guía de SQL](docs/consigna/Guia_TP_SQL.pdf), que es de la cátedra. Los enunciados vienen de las guías de la cátedra y, la mayoría, de *Sistemas de Gestión de Bases de Datos*, de Ramakrishnan y Gehrke. Los datos de prueba son nuestros.
