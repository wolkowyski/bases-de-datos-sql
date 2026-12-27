# Unidad 5: SQL

Las 39 consultas de la [guía de la cátedra](consigna/Guia_TP_SQL.pdf), resueltas y explicadas. Cada una muestra su enunciado, cómo se piensa, la consulta y el resultado sobre los datos de prueba. Todas corren igual en SQLite y en PostgreSQL.

Para correr una: `py consultar.py proveedores/01` (en Linux, `python3`).

**[1. Proveedores y partes](#1-proveedores-y-partes)**

- [1.1 Proveedores con alguna parte roja](#11-proveedores-con-alguna-parte-roja)
- [1.2 Proveedores con alguna parte roja o verde](#12-proveedores-con-alguna-parte-roja-o-verde)
- [1.3 Parte roja o dirección en Packer Street](#13-parte-roja-o-dirección-en-packer-street)
- [1.4 Proveedores con una parte roja y una verde](#14-proveedores-con-una-parte-roja-y-una-verde)
- [1.5 Proveedores que venden todas las partes](#15-proveedores-que-venden-todas-las-partes)
- [1.6 Proveedores que venden todas las rojas](#16-proveedores-que-venden-todas-las-rojas)
- [1.7 Proveedores que venden todas las rojas y verdes](#17-proveedores-que-venden-todas-las-rojas-y-verdes)
- [1.8 Todas las rojas, o todas las verdes](#18-todas-las-rojas-o-todas-las-verdes)
- [1.9 Pares donde el primero cobra más](#19-pares-donde-el-primero-cobra-más)
- [1.10 Partes con al menos dos proveedores](#110-partes-con-al-menos-dos-proveedores)
- [1.11 Las partes más caras de Yosemite Sham](#111-las-partes-más-caras-de-yosemite-sham)
- [1.12 Partes que todos venden a menos de 200](#112-partes-que-todos-venden-a-menos-de-200)

**[2. Vuelos, aviones y pilotos](#2-vuelos-aviones-y-pilotos)**

- [2.a Pilotos certificados para un Boeing](#2a-pilotos-certificados-para-un-boeing)
- [2.b Los nombres de esos pilotos](#2b-los-nombres-de-esos-pilotos)
- [2.c Aviones para volar de Bonn a Madras sin escalas](#2c-aviones-para-volar-de-bonn-a-madras-sin-escalas)
- [2.d Vuelos que puede hacer cada piloto bien pago](#2d-vuelos-que-puede-hacer-cada-piloto-bien-pago)
- [2.e Más de 3.000 de autonomía y ningún Boeing](#2e-más-de-3000-de-autonomía-y-ningún-boeing)
- [2.f Empleados con el mayor salario](#2f-empleados-con-el-mayor-salario)
- [2.g Empleados con el segundo mayor salario](#2g-empleados-con-el-segundo-mayor-salario)
- [2.h Empleados con más certificaciones](#2h-empleados-con-más-certificaciones)
- [2.i Empleados con exactamente tres](#2i-empleados-con-exactamente-tres)
- [2.j Total pagado en salarios](#2j-total-pagado-en-salarios)

**[3. Estudiantes, clases y profesores](#3-estudiantes-clases-y-profesores)**

- [3.a Juniors en una clase de I. Teach](#3a-juniors-en-una-clase-de-i-teach)
- [3.b Clases en el R128 o con más de cinco inscriptos](#3b-clases-en-el-r128-o-con-más-de-cinco-inscriptos)
- [3.c Estudiantes con dos clases a la misma hora](#3c-estudiantes-con-dos-clases-a-la-misma-hora)
- [3.d Profesores que enseñan en todas las aulas](#3d-profesores-que-enseñan-en-todas-las-aulas)
- [3.e Profesores con menos de cinco inscripciones](#3e-profesores-con-menos-de-cinco-inscripciones)
- [3.f Promedio de edad por nivel](#3f-promedio-de-edad-por-nivel)
- [3.g Promedio de edad, sin los JR](#3g-promedio-de-edad-sin-los-jr)
- [3.h Clases de cada profesor en el R128](#3h-clases-de-cada-profesor-en-el-r128)
- [3.i Estudiantes con más clases](#3i-estudiantes-con-más-clases)
- [3.j Estudiantes sin ninguna clase](#3j-estudiantes-sin-ninguna-clase)
- [3.k El nivel más frecuente de cada edad](#3k-el-nivel-más-frecuente-de-cada-edad)

**[4. Empleados y departamentos](#4-empleados-y-departamentos)**

- [4.a Empleados de Hardware y de Software](#4a-empleados-de-hardware-y-de-software)
- [4.b Gerentes con todos sus presupuestos sobre 1.000.000](#4b-gerentes-con-todos-sus-presupuestos-sobre-1000000)
- [4.c Gerentes con el mayor presupuesto](#4c-gerentes-con-el-mayor-presupuesto)
- [4.d Gerentes que controlan más de 5.000.000](#4d-gerentes-que-controlan-más-de-5000000)
- [4.e Los mismos del 4.c, por número](#4e-los-mismos-del-4c-por-número)
- [4.f Todos sobre 1.000.000 y alguno bajo 5.000.000](#4f-todos-sobre-1000000-y-alguno-bajo-5000000)

## 1. Proveedores y partes

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-proveedores-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-proveedores-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-proveedores-dark.svg">
  <img src="img/er-proveedores-light.svg" alt="Proveedores y Parts se vinculan por Catalog, de muchos a muchos, con el atributo cost" width="100%">
</picture>

Un proveedor vende muchas partes y una parte la venden muchos proveedores. El precio depende de los dos, así que es un atributo del vínculo: `Catalog` es una tabla propia y su clave es el par.

- **Proveedores**(<ins>sid</ins>, sname, address)
- **Parts**(<ins>pid</ins>, pname, color)
- **Catalog**(<ins>sid, pid</ins>, cost) · sid → Proveedores, pid → Parts

[`esquema.sql`](../sql/proveedores/esquema.sql) · [`datos.sql`](../sql/proveedores/datos.sql)

<details>
<summary><b>Datos de prueba</b></summary>

**Proveedores**

```text
 sid | sname             | address
 ----+-------------------+--------------------
 1   | Yosemite Sham     | Av. 9 de Julio 1200
 2   | Acme Widget       | 221 Packer Street
 3   | Big Red Tool      | French 414
 4   | Perfunctory Parts | Av. Alberdi 50
 5   | Blue Only         | Calle Azul 7
 (5 filas)
```

**Parts**

```text
 pid | pname           | color
 ----+-----------------+------
 1   | Tornillo        | roja
 2   | Tuerca          | roja
 3   | Arandela        | verde
 4   | Bulon           | verde
 5   | Clavo           | azul
 6   | Resorte         | azul
 7   | Junta           | negra
 8   | Arandela grower | azul
 (8 filas)
```

**Catalog**

```text
 sid | pid | cost
 ----+-----+-----
 1   | 1   | 150
 1   | 2   | 300
 1   | 3   | 80
 1   | 4   | 300
 1   | 5   | 100
 1   | 6   | 45
 1   | 7   | 20
 1   | 8   | 50
 2   | 3   | 210
 2   | 5   | 90
 2   | 8   | 60
 3   | 1   | 120
 3   | 2   | 250
 3   | 5   | 110
 3   | 8   | 200
 4   | 1   | 130
 4   | 3   | 70
 4   | 4   | 60
 4   | 5   | 95
 4   | 8   | 55
 5   | 5   | 105
 5   | 6   | 40
 5   | 8   | 58
 (23 filas)
```

</details>

### 1.1 Proveedores con alguna parte roja

> Encuentre los snombres de Proveedores que provean alguna parte roja.

El color está en `Parts` y el nombre en `Proveedores`; `Catalog` une a las dos. `DISTINCT` hace falta porque un proveedor con dos partes rojas saldría dos veces.

```sql
SELECT DISTINCT p.sname
FROM Proveedores p
INNER JOIN Catalog c ON p.sid = c.sid
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja';
```

```text
 sname
 -----------------
 Big Red Tool
 Perfunctory Parts
 Yosemite Sham
 (3 filas)
```

[`01.sql`](../sql/proveedores/consultas/01.sql) · En álgebra: [3.1](unidad-4-algebra-relacional.md#31-proveedores-con-alguna-parte-roja)

### 1.2 Proveedores con alguna parte roja o verde

> Encuentre los sids de Proveedores que provean alguna parte roja o verde.

El `sid` ya está en `Catalog`, así que no se usa `Proveedores`. El `OR` va en un solo `WHERE` porque las dos condiciones miran la misma parte.

```sql
SELECT DISTINCT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja' OR pt.color = 'verde';
```

```text
 sid
 ---
 1
 2
 3
 4
 (4 filas)
```

[`02.sql`](../sql/proveedores/consultas/02.sql) · En álgebra: [3.2](unidad-4-algebra-relacional.md#32-proveedores-con-alguna-parte-roja-o-verde)

### 1.3 Parte roja o dirección en Packer Street

> Encuentre los sids de Proveedores que provean alguna parte roja o vivan en "221 Packer Street".

La dirección está en `Proveedores` y el color, en `Parts`. Cada condición se resuelve por su lado y `UNION` junta los resultados sin repetir. El proveedor 2 entra solo por la dirección.

```sql
SELECT p.sid
FROM Proveedores p
WHERE p.address = '221 Packer Street'
UNION
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja';
```

```text
 sid
 ---
 1
 2
 3
 4
 (4 filas)
```

[`03.sql`](../sql/proveedores/consultas/03.sql) · En álgebra: [3.3](unidad-4-algebra-relacional.md#33-parte-roja-o-dirección-en-packer-street)

### 1.4 Proveedores con una parte roja y una verde

> Encuentre los sids de Proveedores que provean alguna parte roja y alguna parte verde.

`color = 'roja' AND color = 'verde'` no da nada, porque cada fila tiene un solo color. Se buscan los que venden rojas y los que venden verdes, y se intersecan.

```sql
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja'
INTERSECT
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'verde';
```

```text
 sid
 ---
 1
 4
 (2 filas)
```

[`04.sql`](../sql/proveedores/consultas/04.sql) · En álgebra: [3.4](unidad-4-algebra-relacional.md#34-proveedores-con-una-parte-roja-y-una-verde)

### 1.5 Proveedores que venden todas las partes

> Encuentre los sids de Proveedores que provean cada parte.

«Cada parte» es una división. Un proveedor las vende todas cuando la cantidad de partes distintas que vende es igual a la cantidad de partes que existen.

```sql
SELECT c.sid
FROM Catalog c
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (SELECT COUNT(*) FROM Parts);
```

```text
 sid
 ---
 1
 (1 fila)
```

[`05.sql`](../sql/proveedores/consultas/05.sql) · En álgebra: [3.5](unidad-4-algebra-relacional.md#35-proveedores-que-venden-todas-las-partes)

### 1.6 Proveedores que venden todas las rojas

> Encuentre los sids de Proveedores que provean cada parte roja.

La misma división, solo con las rojas. El filtro va en los dos lados: en lo que vende el proveedor y en el total con el que se compara.

```sql
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja'
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (
    SELECT COUNT(*)
    FROM Parts
    WHERE color = 'roja'
);
```

```text
 sid
 ---
 1
 3
 (2 filas)
```

[`06.sql`](../sql/proveedores/consultas/06.sql) · En álgebra: [3.6](unidad-4-algebra-relacional.md#36-proveedores-que-venden-todas-las-rojas)

### 1.7 Proveedores que venden todas las rojas y verdes

> Encuentre los sids de Proveedores que provean cada parte verde o roja.

El divisor es un solo conjunto, el de las partes que son rojas o verdes, y hay que venderlas todas.

```sql
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja' OR pt.color = 'verde'
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (
    SELECT COUNT(*)
    FROM Parts
    WHERE color = 'roja' OR color = 'verde'
);
```

```text
 sid
 ---
 1
 (1 fila)
```

[`07.sql`](../sql/proveedores/consultas/07.sql) · En álgebra: [3.7](unidad-4-algebra-relacional.md#37-proveedores-que-venden-todas-las-rojas-y-verdes)

### 1.8 Todas las rojas, o todas las verdes

> Encuentre los sids de Proveedores que provean cada parte roja o provean cada parte verde.

Acá son dos divisiones, y alcanza con cumplir una. Por eso entran dos proveedores más que en el 1.7: el 3, que vende todas las rojas, y el 4, que vende todas las verdes.

```sql
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja'
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (SELECT COUNT(*) FROM Parts WHERE color = 'roja')
UNION
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'verde'
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (SELECT COUNT(*) FROM Parts WHERE color = 'verde');
```

```text
 sid
 ---
 1
 3
 4
 (3 filas)
```

[`08.sql`](../sql/proveedores/consultas/08.sql) · En álgebra: [3.8](unidad-4-algebra-relacional.md#38-todas-las-rojas-o-todas-las-verdes)

### 1.9 Pares donde el primero cobra más

> Encuentre los pares de sids tal que el proveedor con el primer sid cobre más por alguna parte que el proveedor con el segundo sid.

El catálogo se cruza consigo mismo: `c1` es el que cobra más y `c2`, el que cobra menos por la misma parte. Sin `DISTINCT`, un par saldría una vez por cada parte en la que el primero es más caro.

```sql
SELECT DISTINCT c1.sid AS sid_1, c2.sid AS sid_2
FROM Catalog c1
INNER JOIN Catalog c2 ON c1.pid = c2.pid
WHERE c1.cost > c2.cost;
```

```text
 sid_1 | sid_2
 ------+------
 1     | 2
 1     | 3
 1     | 4
 1     | 5
 2     | 1
 2     | 4
 2     | 5
 3     | 1
 3     | 2
 3     | 4
 3     | 5
 4     | 1
 4     | 2
 4     | 3
 5     | 1
 5     | 2
 5     | 4
 (17 filas)
```

[`09.sql`](../sql/proveedores/consultas/09.sql) · En álgebra: [3.9](unidad-4-algebra-relacional.md#39-pares-donde-el-primero-cobra-más)

### 1.10 Partes con al menos dos proveedores

> Encuentre los pids de partes provistas por al menos dos proveedores diferentes.

Se agrupa por parte y se cuentan sus proveedores. Queda afuera la 7, que la vende uno solo.

```sql
SELECT pid
FROM Catalog
GROUP BY pid
HAVING COUNT(DISTINCT sid) >= 2;
```

```text
 pid
 ---
 1
 2
 3
 4
 5
 6
 8
 (7 filas)
```

[`10.sql`](../sql/proveedores/consultas/10.sql) · En álgebra: [3.10](unidad-4-algebra-relacional.md#310-partes-con-al-menos-dos-proveedores)

### 1.11 Las partes más caras de Yosemite Sham

> Encuentre los pids de las partes más caras provistas por el proveedor llamado Yosemite Sham.

La subconsulta busca su precio más alto y la consulta se queda con las partes que cuestan eso. Al comparar con `MAX` no se pierden los empates: la 2 y la 4 cuestan 300.

```sql
SELECT DISTINCT c.pid
FROM Catalog c
INNER JOIN Proveedores p ON c.sid = p.sid
WHERE p.sname = 'Yosemite Sham'
  AND c.cost = (
      SELECT MAX(c2.cost)
      FROM Catalog c2
      INNER JOIN Proveedores p2 ON c2.sid = p2.sid
      WHERE p2.sname = 'Yosemite Sham'
  );
```

```text
 pid
 ---
 2
 4
 (2 filas)
```

[`11.sql`](../sql/proveedores/consultas/11.sql) · En álgebra: [3.11](unidad-4-algebra-relacional.md#311-las-partes-más-caras-de-yosemite-sham)

### 1.12 Partes que todos venden a menos de 200

> Encuentre los pids de partes provistas por cada proveedor a menos de $200. (Si algún proveedor no provee la parte o cobra $200 o más, la parte no se lista.)

Son dos condiciones por parte: que la vendan todos los proveedores y que el más caro cobre menos de 200. La 8 la venden todos, pero uno la cobra justo 200, así que no entra.

```sql
SELECT pid
FROM Catalog
GROUP BY pid
HAVING COUNT(DISTINCT sid) = (SELECT COUNT(*) FROM Proveedores)
   AND MAX(cost) < 200;
```

```text
 pid
 ---
 5
 (1 fila)
```

[`12.sql`](../sql/proveedores/consultas/12.sql) · En álgebra: [3.12](unidad-4-algebra-relacional.md#312-partes-que-todos-venden-a-menos-de-200)

## 2. Vuelos, aviones y pilotos

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-vuelos-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-vuelos-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-vuelos-dark.svg">
  <img src="img/er-vuelos-light.svg" alt="Empleados y Avión se vinculan por Certificados, de muchos a muchos. Vuelos está solo" width="100%">
</picture>

Un piloto es un empleado con al menos una certificación. `Vuelos` no tiene vínculos: las consultas lo relacionan comparando la distancia con la autonomía del avión.

- **Vuelos**(<ins>flno</ins>, from, to, distance, departs, arrives)
- **Avión**(<ins>aid</ins>, aname, cruisingrange)
- **Empleados**(<ins>eid</ins>, ename, salary)
- **Certificados**(<ins>eid, aid</ins>) · eid → Empleados, aid → Avión

[`esquema.sql`](../sql/vuelos/esquema.sql) · [`datos.sql`](../sql/vuelos/datos.sql)

<details>
<summary><b>Datos de prueba</b></summary>

**Vuelos**

```text
 flno | from         | to           | distance | departs | arrives
 -----+--------------+--------------+----------+---------+--------
 101  | Bonn         | Madras       | 6000     | 08:00   | 17:30
 103  | Madras       | Bonn         | 6000     | 20:00   | 06:10
 104  | Resistencia  | Buenos Aires | 800      | 07:15   | 08:45
 105  | Buenos Aires | Madrid       | 10000    | 22:00   | 14:30
 106  | Corrientes   | Resistencia  | 20       | 12:00   | 12:20
 (5 filas)
```

**Avión**

```text
 aid | aname              | cruisingrange
 ----+--------------------+--------------
 1   | Boeing 737-800     | 5600
 2   | Boeing 747-400     | 13000
 3   | Airbus A320        | 6100
 4   | Embraer E190       | 4500
 5   | Cessna 208 Caravan | 1700
 6   | Airbus A380        | 15000
 (6 filas)
```

**Empleados**

```text
 eid | ename   | salary
 ----+---------+-------
 1   | Ana     | 150000
 2   | Bruno   | 120000
 3   | Carla   | 90000
 4   | Diego   | 150000
 5   | Elena   | 120000
 6   | Facundo | 60000
 (6 filas)
```

**Certificados**

```text
 eid | aid
 ----+----
 1   | 1
 1   | 2
 1   | 3
 1   | 6
 2   | 3
 2   | 4
 2   | 5
 3   | 4
 3   | 5
 6   | 5
 (10 filas)
```

</details>

### 2.a Pilotos certificados para un Boeing

> Encuentre los eids de pilotos certificados para algún avión Boeing.

Alcanza con `Certificados` y `Avión`. Va `LIKE 'Boeing%'` porque el nombre trae el modelo, como *Boeing 747-400*.

```sql
SELECT DISTINCT C.eid
FROM Certificados C
JOIN Avión A ON C.aid = A.aid
WHERE A.aname LIKE 'Boeing%';
```

```text
 eid
 ---
 1
 (1 fila)
```

[`a.sql`](../sql/vuelos/consultas/a.sql) · En álgebra: [5.1](unidad-4-algebra-relacional.md#51-pilotos-certificados-para-un-boeing)

### 2.b Los nombres de esos pilotos

> Encuentre los nombres de pilotos certificados para algún avión Boeing.

La consulta anterior con un `JOIN` más, para llegar al nombre.

```sql
SELECT DISTINCT E.ename
FROM Empleados E
JOIN Certificados C ON E.eid = C.eid
JOIN Avión A ON C.aid = A.aid
WHERE A.aname LIKE 'Boeing%';
```

```text
 ename
 -----
 Ana
 (1 fila)
```

[`b.sql`](../sql/vuelos/consultas/b.sql) · En álgebra: [5.2](unidad-4-algebra-relacional.md#52-los-nombres-de-esos-pilotos)

### 2.c Aviones para volar de Bonn a Madras sin escalas

> Encuentre los aids de todos los aviones que pueden ser usados para vuelos sin escala desde Bonn hasta Madras.

Un avión sirve si su autonomía alcanza la distancia del vuelo, así que el `JOIN` compara con `>=` en lugar de igualar una clave. `from` y `to` son palabras reservadas y van entre comillas.

```sql
SELECT DISTINCT A.aid
FROM Avión A
JOIN Vuelos V ON A.cruisingrange >= V.distance
WHERE V."from" = 'Bonn' AND V."to" = 'Madras';
```

```text
 aid
 ---
 2
 3
 6
 (3 filas)
```

[`c.sql`](../sql/vuelos/consultas/c.sql) · En álgebra: [5.3](unidad-4-algebra-relacional.md#53-aviones-para-volar-de-bonn-a-madras-sin-escalas)

### 2.d Vuelos que puede hacer cada piloto bien pago

> Identifique los vuelos que pueden ser piloteados por cada piloto cuyo salario sea mayor a $100,000.

Una división: el vuelo entra si no existe un piloto bien pago que no lo pueda volar. Diego gana 150.000 pero no tiene certificaciones, así que no es piloto y no cuenta. El vuelo 105 queda afuera porque ningún avión de Bruno llega a 10.000.

```sql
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
```

```text
 flno
 ----
 101
 103
 104
 106
 (4 filas)
```

[`d.sql`](../sql/vuelos/consultas/d.sql) · En álgebra: [5.4](unidad-4-algebra-relacional.md#54-vuelos-que-puede-hacer-cada-piloto-bien-pago)

### 2.e Más de 3.000 de autonomía y ningún Boeing

> Encuentre los nombres de pilotos que pueden operar aviones con un rango mayor a 3,000 millas pero que NO estén certificados para ningún avión Boeing.

A los pilotos con algún avión de más de 3.000 se les sacan los que tienen un Boeing. La resta es por piloto: con `aname NOT LIKE 'Boeing%'` en el mismo `WHERE` quedaría Ana, que tiene dos Boeing y también dos Airbus.

```sql
SELECT DISTINCT E.ename
FROM Empleados E
JOIN Certificados C ON E.eid = C.eid
JOIN Avión A ON C.aid = A.aid
WHERE A.cruisingrange > 3000
  AND E.eid NOT IN (
      SELECT C2.eid
      FROM Certificados C2
      JOIN Avión A2 ON C2.aid = A2.aid
      WHERE A2.aname LIKE 'Boeing%'
  );
```

```text
 ename
 -----
 Bruno
 Carla
 (2 filas)
```

[`e.sql`](../sql/vuelos/consultas/e.sql) · En álgebra: [5.5](unidad-4-algebra-relacional.md#55-más-de-3000-de-autonomía-y-ningún-boeing)

### 2.f Empleados con el mayor salario

> Encuentre los eids de empleados que ganan el mayor salario.

Al comparar con el máximo salen todos los que empatan: Ana y Diego ganan 150.000.

```sql
SELECT eid
FROM Empleados
WHERE salary = (SELECT MAX(salary) FROM Empleados);
```

```text
 eid
 ---
 1
 4
 (2 filas)
```

[`f.sql`](../sql/vuelos/consultas/f.sql) · En álgebra: [5.6](unidad-4-algebra-relacional.md#56-empleados-con-el-mayor-salario)

### 2.g Empleados con el segundo mayor salario

> Encuentre los eids de empleados que ganan el segundo mayor salario.

El segundo salario es el máximo de los que están debajo del máximo. Ordenar y tomar la segunda fila no sirve, porque en el primer puesto hay un empate.

```sql
SELECT eid
FROM Empleados
WHERE salary = (
    SELECT MAX(salary)
    FROM Empleados
    WHERE salary < (SELECT MAX(salary) FROM Empleados)
);
```

```text
 eid
 ---
 2
 5
 (2 filas)
```

[`g.sql`](../sql/vuelos/consultas/g.sql) · En álgebra: [5.7](unidad-4-algebra-relacional.md#57-empleados-con-el-segundo-mayor-salario)

### 2.h Empleados con más certificaciones

> Encuentre los eids de empleados que están certificados para el mayor número de aviones.

`WITH` le pone nombre al conteo por empleado para usarlo dos veces: una para sacar el máximo y otra para ver quién lo alcanza.

```sql
WITH ConteoCertificaciones AS (
    SELECT eid, COUNT(aid) AS total_aviones
    FROM Certificados
    GROUP BY eid
)
SELECT eid
FROM ConteoCertificaciones
WHERE total_aviones = (SELECT MAX(total_aviones) FROM ConteoCertificaciones);
```

```text
 eid
 ---
 1
 (1 fila)
```

[`h.sql`](../sql/vuelos/consultas/h.sql)

### 2.i Empleados con exactamente tres

> Encuentre los eids de los empleados que están certificados para exactamente tres aviones.

`HAVING` filtra los grupos por su cantidad. `WHERE` no puede, porque mira una fila por vez.

```sql
SELECT eid
FROM Certificados
GROUP BY eid
HAVING COUNT(aid) = 3;
```

```text
 eid
 ---
 2
 (1 fila)
```

[`i.sql`](../sql/vuelos/consultas/i.sql) · En álgebra: [5.9](unidad-4-algebra-relacional.md#59-empleados-con-exactamente-tres)

### 2.j Total pagado en salarios

> Encuentre la cantidad total de dinero pagado en concepto de salario.

Sin `GROUP BY`, la función de agregación toma la tabla entera como un solo grupo.

```sql
SELECT SUM(salary) AS salario_total
FROM Empleados;
```

```text
 salario_total
 -------------
 690000
 (1 fila)
```

[`j.sql`](../sql/vuelos/consultas/j.sql)

## 3. Estudiantes, clases y profesores

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-universidad-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-universidad-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-universidad-dark.svg">
  <img src="img/er-universidad-light.svg" alt="Student y Class se vinculan por Inscripto, de muchos a muchos. Cada Class tiene exactamente un Faculty, por Dicta" width="100%">
</picture>

Cada clase la dicta exactamente un profesor, así que `Dicta` no necesita una tabla: es la columna `fid` de `Class`.

- **Student**(<ins>snum</ins>, sname, major, level, age)
- **Faculty**(<ins>fid</ins>, fname, deptid)
- **Class**(<ins>name</ins>, meets_at, room, fid) · fid → Faculty
- **Inscripto**(<ins>snum, cname</ins>) · snum → Student, cname → Class

[`esquema.sql`](../sql/universidad/esquema.sql) · [`datos.sql`](../sql/universidad/datos.sql)

<details>
<summary><b>Datos de prueba</b></summary>

**Student**

```text
 snum | sname      | major     | level | age
 -----+------------+-----------+-------+----
 1    | Ana Sosa   | Sistemas  | JR    | 20
 2    | Luis Diaz  | Sistemas  | JR    | 21
 3    | Marta Ruiz | Civil     | SR    | 22
 4    | Pedro Gil  | Quimica   | FR    | 18
 5    | Sofia Rey  | Sistemas  | FR    | 18
 6    | Tomas Paz  | Electrica | SO    | 19
 7    | Julia Vera | Sistemas  | SO    | 18
 8    | Nico Lago  | Civil     | SR    | 23
 9    | Ema Rios   | Quimica   | SO    | 20
 (9 filas)
```

**Faculty**

```text
 fid | fname    | deptid
 ----+----------+-------
 1   | I. Teach | 10
 2   | M. Gomez | 10
 3   | R. Lopez | 20
 4   | S. Paz   | 20
 (4 filas)
```

**Class**

```text
 name                | meets_at | room | fid
 --------------------+----------+------+----
 Algoritmos          | TT 14    | R15  | 1
 Analisis Numerico   | TT 9     | R128 | 3
 Bases de Datos      | MWF 10   | R20  | 1
 Disenio de Sistemas | MWF 8    | R128 | 1
 Fisica I            | MWF 10   | R15  | 2
 (5 filas)
```

**Inscripto**

```text
 snum | cname
 -----+--------------------
 1    | Algoritmos
 1    | Bases de Datos
 1    | Fisica I
 2    | Bases de Datos
 2    | Disenio de Sistemas
 3    | Analisis Numerico
 3    | Bases de Datos
 4    | Bases de Datos
 4    | Fisica I
 5    | Bases de Datos
 6    | Bases de Datos
 7    | Algoritmos
 9    | Algoritmos
 (13 filas)
```

</details>

### 3.a Juniors en una clase de I. Teach

> Encuentre los nombres de todos los estudiantes Juniors (level = JR) que estén inscriptos en una clase dictada por I. Teach.

El nivel está en `Student` y el profesor en `Faculty`; en el medio están la inscripción y la clase. `DISTINCT` hace falta porque Ana cursa dos materias con I. Teach.

```sql
SELECT DISTINCT s.sname
FROM Student s
INNER JOIN Inscripto i ON s.snum = i.snum
INNER JOIN Class c ON i.cname = c.name
INNER JOIN Faculty f ON c.fid = f.fid
WHERE s.level = 'JR' AND f.fname = 'I. Teach';
```

```text
 sname
 ---------
 Ana Sosa
 Luis Diaz
 (2 filas)
```

[`a.sql`](../sql/universidad/consultas/a.sql)

### 3.b Clases en el R128 o con más de cinco inscriptos

> Encuentre los nombres de todas las clases que se dicten en el aula R128 o tengan más de cinco estudiantes inscriptos.

El aula es una columna y los inscriptos, un conteo. Cada condición va en su consulta y `UNION` las junta sin repetir.

```sql
SELECT name
FROM Class
WHERE room = 'R128'
UNION
SELECT cname AS name
FROM Inscripto
GROUP BY cname
HAVING COUNT(snum) > 5;
```

```text
 name
 -------------------
 Analisis Numerico
 Bases de Datos
 Disenio de Sistemas
 (3 filas)
```

[`b.sql`](../sql/universidad/consultas/b.sql)

### 3.c Estudiantes con dos clases a la misma hora

> Encuentre los nombres de todos los estudiantes que están inscriptos en dos clases que se dictan a la misma hora.

`Inscripto` se cruza consigo misma para comparar de a dos las clases de cada estudiante. `c1.name <> c2.name` evita comparar una clase con ella misma.

```sql
SELECT DISTINCT s.sname
FROM Student s
INNER JOIN Inscripto i1 ON s.snum = i1.snum
INNER JOIN Inscripto i2 ON s.snum = i2.snum
INNER JOIN Class c1 ON i1.cname = c1.name
INNER JOIN Class c2 ON i2.cname = c2.name
WHERE c1.meets_at = c2.meets_at AND c1.name <> c2.name;
```

```text
 sname
 ---------
 Ana Sosa
 Pedro Gil
 (2 filas)
```

[`c.sql`](../sql/universidad/consultas/c.sql)

### 3.d Profesores que enseñan en todas las aulas

> Encuentre los nombres de los miembros de la facultad que dictan clases en cada aula en la cual se dicta alguna clase.

Una división con doble negación: a las aulas donde se dicta algo se les sacan las aulas donde enseña ese profesor. Si no queda ninguna, enseña en todas.

```sql
SELECT f.fname
FROM Faculty f
WHERE NOT EXISTS (
    SELECT c1.room FROM Class c1
    EXCEPT
    SELECT c2.room FROM Class c2 WHERE c2.fid = f.fid
);
```

```text
 fname
 --------
 I. Teach
 (1 fila)
```

[`d.sql`](../sql/universidad/consultas/d.sql)

### 3.e Profesores con menos de cinco inscripciones

> Encuentre los nombres de los miembros de la facultad para quienes la inscripción combinada de los cursos que dictan es menor a cinco.

`LEFT JOIN` conserva a los profesores sin clases, que suman 0. `COUNT(i.snum)` no cuenta las filas vacías que agrega ese `JOIN`; `COUNT(*)` sí las contaría.

```sql
SELECT f.fname
FROM Faculty f
LEFT JOIN Class c ON f.fid = c.fid
LEFT JOIN Inscripto i ON c.name = i.cname
GROUP BY f.fid, f.fname
HAVING COUNT(i.snum) < 5;
```

```text
 fname
 --------
 M. Gomez
 R. Lopez
 S. Paz
 (3 filas)
```

[`e.sql`](../sql/universidad/consultas/e.sql)

### 3.f Promedio de edad por nivel

> Para cada nivel, liste el nivel y el promedio de edad de los estudiantes de ese nivel.

Un grupo por nivel y el promedio de cada uno.

```sql
SELECT level, AVG(age) AS promedio_edad
FROM Student
GROUP BY level;
```

```text
 level | promedio_edad
 ------+--------------
 FR    | 18
 JR    | 20.5
 SO    | 19
 SR    | 22.5
 (4 filas)
```

[`f.sql`](../sql/universidad/consultas/f.sql)

### 3.g Promedio de edad, sin los JR

> Para todos los niveles excepto JR, liste el nivel y el promedio de edad de los estudiantes de ese nivel.

`WHERE` saca a los JR antes de agrupar. Con `HAVING` da lo mismo, pero se arma un grupo para descartarlo.

```sql
SELECT level, AVG(age) AS promedio_edad
FROM Student
WHERE level <> 'JR'
GROUP BY level;
```

```text
 level | promedio_edad
 ------+--------------
 FR    | 18
 SO    | 19
 SR    | 22.5
 (3 filas)
```

[`g.sql`](../sql/universidad/consultas/g.sql)

### 3.h Clases de cada profesor en el R128

> Para cada miembro de la facultad que dicta clases en el aula R128, liste su nombre y el total de clases que dicta allí.

`WHERE` deja solo las clases de esa aula y después se cuentan por profesor. I. Teach dicta tres clases, y una sola ahí.

```sql
SELECT f.fname, COUNT(c.name) AS total_clases
FROM Faculty f
INNER JOIN Class c ON f.fid = c.fid
WHERE c.room = 'R128'
GROUP BY f.fid, f.fname;
```

```text
 fname    | total_clases
 ---------+-------------
 I. Teach | 1
 R. Lopez | 1
 (2 filas)
```

[`h.sql`](../sql/universidad/consultas/h.sql)

### 3.i Estudiantes con más clases

> Encuentre los nombres de los estudiantes inscriptos en el máximo número de clases.

Se lee de adentro hacia afuera: cuántas clases tiene cada uno, cuál es el número más grande y quién lo alcanza.

```sql
SELECT s.sname
FROM Student s
INNER JOIN Inscripto i ON s.snum = i.snum
GROUP BY s.snum, s.sname
HAVING COUNT(i.cname) = (
    SELECT MAX(conteo)
    FROM (
        SELECT COUNT(cname) AS conteo
        FROM Inscripto
        GROUP BY snum
    ) AS subconsulta
);
```

```text
 sname
 --------
 Ana Sosa
 (1 fila)
```

[`i.sql`](../sql/universidad/consultas/i.sql)

### 3.j Estudiantes sin ninguna clase

> Encuentre los nombres de los estudiantes no inscriptos en ninguna clase.

No existe ninguna inscripción con su número. `NOT EXISTS` lo dice tal cual.

```sql
SELECT s.sname
FROM Student s
WHERE NOT EXISTS (
    SELECT 1
    FROM Inscripto i
    WHERE i.snum = s.snum
);
```

```text
 sname
 ---------
 Nico Lago
 (1 fila)
```

[`j.sql`](../sql/universidad/consultas/j.sql)

### 3.k El nivel más frecuente de cada edad

> Para cada valor de edad que aparezca en Student, encuentre el nivel que aparece más a menudo. Por ejemplo, si hay más estudiantes de nivel FR con 18 años que de los niveles SR, JR o SO, se debe imprimir el par (18, FR).

Primero se cuentan los estudiantes por edad y nivel. Después, para cada edad, quedan los niveles que llegan a su conteo más alto. A los 20 años empatan JR y SO, y salen los dos.

```sql
WITH ConteoPorEdadNivel AS (
    SELECT age, level, COUNT(*) AS cantidad
    FROM Student
    GROUP BY age, level
)
SELECT c1.age, c1.level
FROM ConteoPorEdadNivel c1
WHERE c1.cantidad = (
    SELECT MAX(c2.cantidad)
    FROM ConteoPorEdadNivel c2
    WHERE c2.age = c1.age
);
```

```text
 age | level
 ----+------
 18  | FR
 19  | SO
 20  | JR
 20  | SO
 21  | JR
 22  | SR
 23  | SR
 (7 filas)
```

[`k.sql`](../sql/universidad/consultas/k.sql)

## 4. Empleados y departamentos

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-empresa-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-empresa-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-empresa-dark.svg">
  <img src="img/er-empresa-light.svg" alt="Emp y Dept se vinculan por Works, de muchos a muchos, con el atributo pct_time, y por Gerencia: cada Dept tiene exactamente un gerente" width="100%">
</picture>

Dos vínculos entre las mismas entidades. Trabajar en un departamento es de muchos a muchos, con un porcentaje del tiempo. Cada departamento tiene un solo gerente, y por eso alcanza con la columna `managerid`.

- **Emp**(<ins>eid</ins>, ename, age, salary)
- **Dept**(<ins>did</ins>, dname, budget, managerid) · managerid → Emp
- **Works**(<ins>eid, did</ins>, pct_time) · eid → Emp, did → Dept

[`esquema.sql`](../sql/empresa/esquema.sql) · [`datos.sql`](../sql/empresa/datos.sql)

<details>
<summary><b>Datos de prueba</b></summary>

**Emp**

```text
 eid | ename  | age | salary
 ----+--------+-----+-------
 1   | Laura  | 45  | 90000
 2   | Martin | 38  | 70000
 3   | Nora   | 29  | 50000
 4   | Oscar  | 50  | 120000
 5   | Paula  | 33  | 60000
 (5 filas)
```

**Dept**

```text
 did | dname     | budget  | managerid
 ----+-----------+---------+----------
 1   | Hardware  | 800000  | 4
 2   | Software  | 3000000 | 1
 3   | Ventas    | 2500000 | 1
 4   | Marketing | 5200000 | 2
 5   | Soporte   | 1500000 | 5
 (5 filas)
```

**Works**

```text
 eid | did | pct_time
 ----+-----+---------
 1   | 2   | 60
 1   | 3   | 40
 2   | 1   | 50
 2   | 2   | 50
 3   | 2   | 100
 4   | 1   | 100
 5   | 5   | 100
 (7 filas)
```

</details>

### 4.a Empleados de Hardware y de Software

> Liste los nombres y las edades de cada empleado que trabaja tanto en el departamento de Hardware como en el de Software.

Trabajar en los dos son dos filas distintas de `Works`. Se arma la lista de cada departamento y se piden los empleados que estén en ambas.

```sql
SELECT E.ename, E.age
FROM Emp E
WHERE E.eid IN (
    SELECT W.eid
    FROM Works W JOIN Dept D ON W.did = D.did
    WHERE D.dname = 'Hardware'
)
AND E.eid IN (
    SELECT W.eid
    FROM Works W JOIN Dept D ON W.did = D.did
    WHERE D.dname = 'Software'
);
```

```text
 ename  | age
 -------+----
 Martin | 38
 (1 fila)
```

[`a.sql`](../sql/empresa/consultas/a.sql)

### 4.b Gerentes con todos sus presupuestos sobre 1.000.000

> Encuentre los managerids de los gerentes que administran solo departamentos con presupuesto mayor a $1.000.000.

«Solo» se resuelve al revés: se sacan los gerentes que tienen algún departamento de 1.000.000 o menos.

```sql
SELECT DISTINCT managerid
FROM Dept
WHERE managerid NOT IN (
    SELECT managerid
    FROM Dept
    WHERE budget <= 1000000
);
```

```text
 managerid
 ---------
 1
 2
 5
 (3 filas)
```

[`b.sql`](../sql/empresa/consultas/b.sql)

### 4.c Gerentes con el mayor presupuesto

> Encuentre los enames de los gerentes que administran los departamentos con los mayores presupuestos. Si un gerente administra más de un departamento, se suman sus presupuestos.

`WITH` suma los presupuestos de cada gerente y después se busca la suma más alta. Laura administra dos departamentos que juntos llegan a 5.500.000.

```sql
WITH PresupuestoTotalPorGerente AS (
    SELECT managerid, SUM(budget) AS presupuesto_total
    FROM Dept
    GROUP BY managerid
)
SELECT E.ename
FROM Emp E
JOIN PresupuestoTotalPorGerente P ON E.eid = P.managerid
WHERE P.presupuesto_total = (SELECT MAX(presupuesto_total) FROM PresupuestoTotalPorGerente);
```

```text
 ename
 -----
 Laura
 (1 fila)
```

[`c.sql`](../sql/empresa/consultas/c.sql)

### 4.d Gerentes que controlan más de 5.000.000

> Encuentre los managerids de los gerentes que controlan más de $5.000.000.

Se compara la suma de cada gerente, así que la condición va en `HAVING`.

```sql
SELECT managerid
FROM Dept
GROUP BY managerid
HAVING SUM(budget) > 5000000;
```

```text
 managerid
 ---------
 1
 2
 (2 filas)
```

[`d.sql`](../sql/empresa/consultas/d.sql)

### 4.e Los mismos del 4.c, por número

> Encuentre los managerids de los gerentes que controlan los mayores presupuestos.

La suma del 4.c, sin pasar por `Emp`, porque se pide el `managerid`.

```sql
WITH PresupuestoTotalPorGerente AS (
    SELECT managerid, SUM(budget) AS presupuesto_total
    FROM Dept
    GROUP BY managerid
)
SELECT managerid
FROM PresupuestoTotalPorGerente
WHERE presupuesto_total = (SELECT MAX(presupuesto_total) FROM PresupuestoTotalPorGerente);
```

```text
 managerid
 ---------
 1
 (1 fila)
```

[`e.sql`](../sql/empresa/consultas/e.sql)

### 4.f Todos sobre 1.000.000 y alguno bajo 5.000.000

> Encuentre los enames de los gerentes que administran solo departamentos con presupuestos de más de $1.000.000, pero al menos uno de ellos con presupuesto menor a $5.000.000.

Si el menor de sus presupuestos supera el millón, todos lo superan. Si ese menor está debajo de 5.000.000, hay al menos uno que lo está. Las dos condiciones miran el mínimo.

```sql
SELECT E.ename
FROM Emp E
JOIN Dept D ON E.eid = D.managerid
GROUP BY E.eid, E.ename
HAVING MIN(D.budget) > 1000000
   AND MIN(D.budget) < 5000000;
```

```text
 ename
 -----
 Laura
 Paula
 (2 filas)
```

[`f.sql`](../sql/empresa/consultas/f.sql)
