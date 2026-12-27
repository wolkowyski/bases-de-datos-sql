# Unidad 3: normalización

Normalizar es dividir una tabla para que cada dato esté una sola vez. Son los cuatro casos del apunte de la cátedra, con otros datos, y entre todos van de la primera a la quinta forma normal.

- [Las formas normales](#las-formas-normales)
- [1. Notas de exámenes](#1-notas-de-exámenes)
- [2. Tareas de un proyecto](#2-tareas-de-un-proyecto)
- [3. Pizzerías](#3-pizzerías)
- [4. Consultorios](#4-consultorios)

## Las formas normales

Una **dependencia funcional** X → Y dice que a cada valor de X le corresponde un solo valor de Y: con el legajo se sabe el nombre, así que legajo → nombre. Sale de las reglas del escenario, no de mirar las filas.

Cada forma normal pide lo de la anterior y algo más. «Lo que no es clave» son las columnas que no forman parte de ninguna clave candidata:

| Forma normal | Qué agrega | Se arregla |
|---|---|---|
| Primera (1FN) | Cada celda tiene un solo valor | Una fila por cada valor |
| Segunda (2FN) | Lo que no es clave depende de la clave entera, no de una parte | Una tabla para cada parte |
| Tercera (3FN) | Lo que no es clave no depende de otra columna que tampoco lo es | Una tabla para esa otra columna |
| Boyce-Codd (FNBC) | Lo que determina a otra columna es siempre una clave | Una tabla para esa dependencia |
| Cuarta (4FN) | Dos listas que no tienen que ver entre sí no van en la misma tabla | Una tabla para cada lista |
| Quinta (5FN) | La tabla no se puede dividir más, salvo repitiendo la clave en cada parte | Esas tablas más chicas |

Dividir una tabla está bien hecho si al juntar las partes vuelven las mismas filas, ni una más ni una menos. En cada ejemplo está la consulta que lo hace.

## 1. Notas de exámenes

> Una planilla guarda las notas de los exámenes. De cada alumno se conoce el legajo, el nombre, el código postal y la localidad; de cada materia, su código y su nombre; de cada examen, la fecha y la nota. Hay una sola nota por alumno y materia, y cada código postal es de una sola localidad. Llévela a la tercera forma normal.

| legajo | alumno | cod_post | localidad | exámenes |
|---|---|---|---|---|
| 101 | Ana Sosa | 3500 | Resistencia | 1 Álgebra, 6/7: 8<br>2 Algoritmos, 8/7: 9 |
| 102 | Bruno Vera | 3400 | Corrientes | 1 Álgebra, 6/7: 4<br>2 Algoritmos, 8/7: 7<br>3 Redes, 10/7: 6 |
| 103 | Carla Ríos | 3500 | Resistencia | 1 Álgebra, 6/7: 10 |

**Primera forma normal.** La última columna es una lista, y el alumno son dos datos en uno. Va una fila por examen, con el nombre separado del apellido. La clave pasa a ser el par (legajo, cod_mat):

- **Planilla**(<ins>legajo, cod_mat</ins>, nombre, apellido, cod_post, localidad, materia, fecha, nota)

`Planilla`

```text
 legajo | cod_mat | nombre | apellido | cod_post | localidad   | materia    | fecha      | nota
 -------+---------+--------+----------+----------+-------------+------------+------------+-----
 101    | 1       | Ana    | Sosa     | 3500     | Resistencia | Álgebra    | 2026-07-06 | 8
 101    | 2       | Ana    | Sosa     | 3500     | Resistencia | Algoritmos | 2026-07-08 | 9
 102    | 1       | Bruno  | Vera     | 3400     | Corrientes  | Álgebra    | 2026-07-06 | 4
 102    | 2       | Bruno  | Vera     | 3400     | Corrientes  | Algoritmos | 2026-07-08 | 7
 102    | 3       | Bruno  | Vera     | 3400     | Corrientes  | Redes      | 2026-07-10 | 6
 103    | 1       | Carla  | Ríos     | 3500     | Resistencia | Álgebra    | 2026-07-06 | 10
 (6 filas)
```

Ahora se repite todo lo demás, y eso trae problemas. Si Bruno se muda hay que cambiar tres filas. Una materia no se puede cargar hasta que alguien la rinda. Si se borra el examen de Carla, se pierde también Carla.

**Segunda forma normal.** Hay columnas que dependen de una parte de la clave:

- legajo → nombre, apellido, cod_post, localidad
- cod_mat → materia
- (legajo, cod_mat) → fecha, nota

Cada una es una tabla: `Alumnos`, `Materias` y `Notas`.

**Tercera forma normal.** En `Alumnos` queda una dependencia que pasa por una columna que no es clave: legajo → cod_post → localidad. La localidad va a su propia tabla.

- **Localidades**(<ins>cod_post</ins>, localidad)
- **Alumnos**(<ins>legajo</ins>, nombre, apellido, cod_post) · cod_post → Localidades
- **Materias**(<ins>cod_mat</ins>, materia)
- **Notas**(<ins>legajo, cod_mat</ins>, fecha, nota) · legajo → Alumnos, cod_mat → Materias

`Localidades`

```text
 cod_post | localidad
 ---------+------------
 3400     | Corrientes
 3500     | Resistencia
 (2 filas)
```

`Alumnos`

```text
 legajo | nombre | apellido | cod_post
 -------+--------+----------+---------
 101    | Ana    | Sosa     | 3500
 102    | Bruno  | Vera     | 3400
 103    | Carla  | Ríos     | 3500
 (3 filas)
```

`Materias`

```text
 cod_mat | materia
 --------+-----------
 1       | Álgebra
 2       | Algoritmos
 3       | Redes
 (3 filas)
```

`Notas`

```text
 legajo | cod_mat | fecha      | nota
 -------+---------+------------+-----
 101    | 1       | 2026-07-06 | 8
 101    | 2       | 2026-07-08 | 9
 102    | 1       | 2026-07-06 | 4
 102    | 2       | 2026-07-08 | 7
 102    | 3       | 2026-07-10 | 6
 103    | 1       | 2026-07-06 | 10
 (6 filas)
```

Cada dato está una sola vez: si Bruno se muda, cambia una fila. Con las claves foráneas se vuelve a la planilla:

```sql
SELECT legajo, cod_mat, nombre, apellido, cod_post, localidad, materia, fecha, nota
FROM Notas
NATURAL JOIN Alumnos
NATURAL JOIN Localidades
NATURAL JOIN Materias;
```

El archivo carga las cuatro tablas desde la planilla, con `INSERT INTO … SELECT DISTINCT`. Si un código postal tuviera dos localidades, la clave primaria de `Localidades` rechazaría la copia.

[`normalizacion-1-notas.sql`](../sql/modelos/normalizacion-1-notas.sql)

## 2. Tareas de un proyecto

> En cada proyecto, una tarea la hace un solo empleado. Cada empleado se especializa en una tarea, y puede estar en varios proyectos. La misma tarea la pueden hacer empleados distintos en proyectos distintos. Llévela a la forma normal de Boyce-Codd.

- **Asignacion**(<ins>proyecto, tarea</ins>, empleado)

`Asignacion`

```text
 proyecto | tarea    | empleado
 ---------+----------+---------
 P1       | Análisis | Vera
 P1       | Diseño   | Sosa
 P2       | Análisis | Vera
 P2       | Pruebas  | Luna
 P3       | Análisis | Ríos
 (5 filas)
```

Las reglas dan dos dependencias:

- (proyecto, tarea) → empleado
- empleado → tarea

Hay dos claves candidatas, (proyecto, tarea) y (proyecto, empleado). Las tres columnas son parte de alguna, así que **está en tercera forma normal**.

**No está en la de Boyce-Codd,** porque *empleado* determina la tarea y no es una clave. Se nota en las filas: que Vera hace análisis está dos veces, y de un empleado sin proyecto no se puede guardar la especialidad. Se separa esa dependencia:

- **Especialidad**(<ins>empleado</ins>, tarea)
- **Participa**(<ins>proyecto, empleado</ins>) · empleado → Especialidad

`Especialidad`

```text
 empleado | tarea
 ---------+---------
 Luna     | Pruebas
 Ríos     | Análisis
 Sosa     | Diseño
 Vera     | Análisis
 (4 filas)
```

`Participa`

```text
 proyecto | empleado
 ---------+---------
 P1       | Sosa
 P1       | Vera
 P2       | Luna
 P2       | Vera
 P3       | Ríos
 (5 filas)
```

```sql
SELECT proyecto, tarea, empleado
FROM Participa
NATURAL JOIN Especialidad;
```

**Lo que se pierde.** La primera dependencia quedó repartida entre las dos tablas, y ninguna clave la controla: nada impide sumar a Ríos al proyecto P1, que ya tiene quien haga el análisis. Por eso a veces conviene quedarse en la tercera. En ese caso se deja `Asignacion`, con una clave foránea (empleado, tarea) hacia `Especialidad`, y se controlan las dos reglas a cambio de repetir la tarea.

[`normalizacion-2-proyectos.sql`](../sql/modelos/normalizacion-2-proyectos.sql)

## 3. Pizzerías

> La tabla dice qué masas hace cada pizzería y en qué zonas reparte. Todas las masas de una pizzería se reparten en todas sus zonas. Llévela a la cuarta forma normal.

- **Reparte**(<ins>pizzeria, masa, zona</ins>)

`Reparte`

```text
 pizzeria | masa    | zona
 ---------+---------+-------------
 Don Luis | fina    | Barranqueras
 Don Luis | fina    | Resistencia
 Don Luis | gruesa  | Barranqueras
 Don Luis | gruesa  | Resistencia
 La Norte | fina    | Corrientes
 La Norte | rellena | Corrientes
 (6 filas)
```

La clave son las tres columnas y no hay ninguna dependencia funcional, así que está en la forma normal de Boyce-Codd. Pero las masas y las zonas son dos listas que no tienen que ver entre sí, y la tabla tiene que combinarlas todas con todas. Eso es una **dependencia multivaluada**: pizzeria →→ masa y pizzeria →→ zona.

Si Don Luis suma una masa, hay que agregar una fila por cada zona. Si falta una, la tabla dice algo que no es cierto. Va una tabla para cada lista:

- **Masas**(<ins>pizzeria, masa</ins>)
- **Zonas**(<ins>pizzeria, zona</ins>)

`Masas`

```text
 pizzeria | masa
 ---------+--------
 Don Luis | fina
 Don Luis | gruesa
 La Norte | fina
 La Norte | rellena
 (4 filas)
```

`Zonas`

```text
 pizzeria | zona
 ---------+-------------
 Don Luis | Barranqueras
 Don Luis | Resistencia
 La Norte | Corrientes
 (3 filas)
```

```sql
SELECT pizzeria, masa, zona
FROM Masas
NATURAL JOIN Zonas;
```

Si una masa se repartiera solo en algunas zonas, las listas ya no serían independientes y la tabla de tres columnas estaría bien como estaba.

[`normalizacion-3-pizzerias.sql`](../sql/modelos/normalizacion-3-pizzerias.sql)

## 4. Consultorios

> La tabla dice qué profesional atiende qué lesión por qué obra social. Vale esta regla: si un profesional trabaja con una obra social, trata una lesión y la obra social la cubre, entonces la atiende por esa obra social. Llévela a la quinta forma normal.

- **Atiende**(<ins>profesional, obra_social, lesion</ins>)

`Atiende`

```text
 profesional | obra_social | lesion
 ------------+-------------+--------
 Paz         | Norte       | rodilla
 Ríos        | Sur         | columna
 Sosa        | Norte       | columna
 Sosa        | Norte       | rodilla
 Sosa        | Sur         | columna
 (5 filas)
```

Está en cuarta forma normal: Sosa atiende columna y rodilla por Norte, pero solo columna por Sur, así que sus obras sociales y sus lesiones no son listas independientes. Desde la obra social o desde la lesión pasa lo mismo. Pero la regla dice que cada fila sale de tres hechos más simples, y cada uno puede ser una tabla:

- **Trabaja_con**(<ins>profesional, obra_social</ins>)
- **Trata**(<ins>profesional, lesion</ins>)
- **Cubre**(<ins>obra_social, lesion</ins>)

`Trabaja_con`

```text
 profesional | obra_social
 ------------+------------
 Paz         | Norte
 Ríos        | Sur
 Sosa        | Norte
 Sosa        | Sur
 (4 filas)
```

`Trata`

```text
 profesional | lesion
 ------------+--------
 Paz         | rodilla
 Ríos        | columna
 Sosa        | columna
 Sosa        | rodilla
 (4 filas)
```

`Cubre`

```text
 obra_social | lesion
 ------------+--------
 Norte       | columna
 Norte       | rodilla
 Sur         | columna
 (3 filas)
```

```sql
SELECT profesional, obra_social, lesion
FROM Trabaja_con
NATURAL JOIN Trata
NATURAL JOIN Cubre;
```

**Hacen falta las tres.** Al juntar solo dos aparece una fila que no estaba:

| Se juntan | Sobra | Por qué no va |
|---|---|---|
| `Trabaja_con` y `Trata` | Sosa, Sur, rodilla | Sur no cubre rodilla |
| `Trabaja_con` y `Cubre` | Paz, Norte, columna | Paz no trata columna |
| `Trata` y `Cubre` | Ríos, Norte, columna | Ríos no trabaja con Norte |

Si Sur empieza a cubrir rodilla, alcanza con una fila en `Cubre`. En la tabla original habría que buscar quiénes la tratan y trabajan con Sur. Sin esa regla no se puede dividir, y la tabla de tres columnas es la correcta.

[`normalizacion-4-consultorios.sql`](../sql/modelos/normalizacion-4-consultorios.sql)
