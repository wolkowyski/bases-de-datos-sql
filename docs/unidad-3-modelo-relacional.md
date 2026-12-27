# Unidad 3: el modelo relacional

Los ocho ejercicios de la guía, las reglas para pasar de un diagrama a las tablas y un esquema más escrito en SQL. Sigue en [normalización](unidad-3-normalizacion.md).

- [1. Los términos del modelo](#1-los-términos-del-modelo)
- [2. Tuplas distintas](#2-tuplas-distintas)
- [3. Independencia de datos](#3-independencia-de-datos)
- [4. Claves](#4-claves)
- [5. Claves a partir de una instancia](#5-claves-a-partir-de-una-instancia)
- [6. Claves foráneas](#6-claves-foráneas)
- [7. Encontrar las claves foráneas](#7-encontrar-las-claves-foráneas)
- [8. Borrar lo que otro usa](#8-borrar-lo-que-otro-usa)
- [De un diagrama a las tablas](#de-un-diagrama-a-las-tablas)
- [Un esquema para escribir en SQL](#un-esquema-para-escribir-en-sql)

## 1. Los términos del modelo

> Defina esquema de una relación, esquema de una base de datos relacional, instancia, cardinalidad y grado.

| Término | Qué es | En `Proveedores` |
|---|---|---|
| **Esquema de una relación** | Su nombre, y el nombre y el dominio de cada columna | `Proveedores(sid: entero, sname: texto, address: texto)` |
| **Esquema de una base de datos** | Los esquemas de todas sus relaciones | `Proveedores`, `Parts` y `Catalog` |
| **Instancia de una relación** | Las filas que tiene en un momento | Los cinco proveedores cargados |
| **Cardinalidad** | Cuántas filas tiene la instancia | 5 |
| **Grado** | Cuántas columnas tiene el esquema | 3 |

## 2. Tuplas distintas

> ¿Cuántas tuplas distintas hay en una instancia de una relación de cardinalidad 22?

**22.** Una relación es un conjunto, así que no tiene tuplas repetidas. Una tabla de SQL sí las puede tener, si no se le declara una clave.

## 3. Independencia de datos

> ¿Provee el modelo relacional independencia física y lógica de datos?

**Las dos.** La física, porque una tabla no dice nada de cómo se guarda: se puede ordenar el archivo o agregar un índice sin cambiar ninguna consulta. La lógica, por medio de las vistas: si las tablas cambian, una vista puede seguir mostrando las de antes.

## 4. Claves

> ¿Cuál es la diferencia entre una clave candidata y la clave primaria? ¿Qué es una superclave?

- **Superclave.** Un conjunto de columnas que no se repite en dos filas. Puede tener columnas de más: `{sid, sname}` es superclave de `Proveedores`.
- **Clave candidata.** Una superclave a la que no le sobra nada: si se le saca una columna, deja de identificar. Una tabla puede tener varias, como el `dni` y el número de empleado.
- **Clave primaria.** La candidata que se elige para identificar las filas. Hay una sola por tabla, no acepta `NULL`, y suele ser a la que apuntan las claves foráneas. Las demás se declaran con `UNIQUE`.

## 5. Claves a partir de una instancia

> Dada esta instancia de Alumnos, suponiendo que es válida, dé un ejemplo de un atributo que no sea clave candidata. ¿Hay alguno del que se pueda decir que sí lo es?

| aid | nombre | login | edad | promedio |
|---|---|---|:---:|:---:|
| 50000 | Dave | dave@cs | 19 | 3.3 |
| 53831 | Jones | jones@cs | 18 | 3.4 |
| 53832 | Smith | smith@math | 18 | 3.2 |
| 53650 | Smith | smith@ee | 19 | 3.8 |
| 53688 | Guldu | guldu@music | 11 | 1.8 |
| 53666 | Madayan | madayan@music | 12 | 2.0 |

**5.1.** `nombre` no es clave candidata, porque hay dos Smith. `edad` tampoco: se repiten el 18 y el 19.

**5.2.** De ninguno. Una clave es una regla que vale para todas las instancias posibles, y esta es una sola. En `promedio` no hay repetidos, pero mañana puede haber dos alumnos con 3.4. Una instancia sirve para descartar una clave, nunca para confirmarla.

## 6. Claves foráneas

> ¿Qué es una restricción de clave foránea? ¿Por qué son importantes? ¿Qué es la integridad referencial?

Es la regla de que los valores de una columna tienen que existir como clave en otra tabla. Con `Catalog.sid` que apunta a `Proveedores`, no se puede cargar un precio de un proveedor que no existe.

Son importantes porque los datos relacionados están en tablas distintas, y nada más los mantiene de acuerdo. Sin ellas, borrar un proveedor dejaría precios de nadie.

La **integridad referencial** es ese estado: que toda referencia apunte a una fila que existe. La base la controla en cada inserción, borrado y cambio.

## 7. Encontrar las claves foráneas

> Dadas las relaciones Students, Faculty, Courses, Rooms, Enrolled, Teaches y Meets_In, liste todas las claves foráneas y dé un ejemplo de una restricción que no sea de clave primaria ni foránea.

**7.1.** Son seis, y todas están en las tablas que vinculan a otras:

| Tabla | Columna | Apunta a |
|---|---|---|
| Enrolled | sid | Students |
| Enrolled | cid | Courses |
| Teaches | fid | Faculty |
| Teaches | cid | Courses |
| Meets_In | cid | Courses |
| Meets_In | rno | Rooms |

**7.2.** Que en un aula no haya dos cursos a la misma hora: `UNIQUE (rno, time)` en `Meets_In`. Otra es que la edad de un alumno tenga sentido: `CHECK (age >= 16)`.

**En SQL:** [`unidad-3-cursos.sql`](../sql/modelos/unidad-3-cursos.sql)

- **Students**(<ins>sid</ins>, name, login, age, gpa)
- **Faculty**(<ins>fid</ins>, fname, sal)
- **Courses**(<ins>cid</ins>, cname, credits)
- **Rooms**(<ins>rno</ins>, address, capacity)
- **Enrolled**(<ins>sid, cid</ins>, grade) · sid → Students, cid → Courses
- **Teaches**(<ins>fid, cid</ins>) · fid → Faculty, cid → Courses
- **Meets_In**(<ins>cid, rno, time</ins>) · cid → Courses, rno → Rooms

## 8. Borrar lo que otro usa

> Con las relaciones Emp, Works y Dept, dé un ejemplo de clave foránea que involucre a Dept. ¿Qué opciones hay cuando se quiere borrar un departamento? Escriba las sentencias que crean las tablas.

**8.a.** `Works.did` apunta a `Dept`: nadie puede trabajar en un departamento que no existe. Al borrar un departamento donde trabaja alguien, hay cuatro opciones:

| Opción | En SQL | Qué pasa |
|---|---|---|
| Rechazar | `ON DELETE NO ACTION`, la que va por defecto, o `RESTRICT` | El borrado falla |
| Borrar en cascada | `ON DELETE CASCADE` | Se borran también las filas de `Works` |
| Dejar en nulo | `ON DELETE SET NULL` | La columna queda en `NULL`. Acá no se puede, porque `did` es parte de la clave |
| Poner otro valor | `ON DELETE SET DEFAULT` | Pasan al departamento por defecto, que tiene que existir |

`Dept` tiene además su propia clave foránea: `managerid`, que apunta a `Emp`.

**8.b.** Es el [esquema de la unidad 5](../sql/empresa/esquema.sql). `Dept` se crea antes que `Works`, porque una clave foránea necesita que la otra tabla ya exista:

```sql
CREATE TABLE Emp (
    eid    INTEGER       PRIMARY KEY,
    ename  VARCHAR(40)   NOT NULL,
    age    INTEGER       NOT NULL,
    salary NUMERIC(10,2) NOT NULL
);

CREATE TABLE Dept (
    did       INTEGER       PRIMARY KEY,
    dname     VARCHAR(40)   NOT NULL,
    budget    NUMERIC(12,2) NOT NULL,
    managerid INTEGER       NOT NULL REFERENCES Emp (eid)
);

CREATE TABLE Works (
    eid      INTEGER NOT NULL REFERENCES Emp (eid),
    did      INTEGER NOT NULL REFERENCES Dept (did),
    pct_time INTEGER NOT NULL CHECK (pct_time BETWEEN 1 AND 100),
    PRIMARY KEY (eid, did)
);
```

## De un diagrama a las tablas

Las reglas con las que se pasaron a SQL todos los modelos de la unidad 2:

| En el diagrama | En las tablas | Ejemplo |
|---|---|---|
| Entidad | Una tabla con su clave | `Cliente` |
| Vínculo de muchos a muchos | Una tabla con las claves de las dos entidades, que juntas son la suya | `Incluye` |
| Flecha: a lo sumo uno | Una columna en la tabla de ese lado, que puede ser `NULL` | `id_supervisor` |
| Flecha con línea gruesa: exactamente uno | La misma columna con `NOT NULL` | `dni_cliente` en `Pedido` |
| Vínculo ternario | Una tabla con las tres claves | `Visualiza` |
| Entidad débil | La clave de la fuerte y la parcial, con `ON DELETE CASCADE` | `Pago` |
| Jerarquía | Una tabla por entidad, todas con la misma clave | `Personal` y `Doctor` |
| Agregación | Una columna en la tabla del vínculo recuadrado | `dni_supervisor` en `Asiste` |

Lo que no entra en estas reglas es la participación total de un vínculo de muchos a muchos. Cada archivo dice, en su comentario, qué queda afuera.

## Un esquema para escribir en SQL

> Escriba en SQL este esquema, con las acciones que indica cada clave foránea: al cambiar un `dni`, el cambio se propaga; un empleado no se puede borrar mientras sea contratado o de planta, y sus hijos se borran con él.

- **Empleados**(<ins>dni</ins>, nombre_y_apellido, salario, telefono)
- **Contratados**(<ins>dni</ins>, desde, hasta) · dni → Empleados
- **De_planta**(<ins>dni</ins>) · dni → Empleados
- **Departamentos**(<ins>nro_dto</ins>, nombre_dto, presupuesto, administrador, desde) · administrador → Empleados
- **Hijos**(<ins>padre, nombre</ins>, edad) · padre → Empleados
- **Disciplinas**(<ins>nombre</ins>, costo)
- **Practican**(<ins>padre, hijo, disciplina</ins>) · (padre, hijo) → Hijos, disciplina → Disciplinas
- **Trabajan_en**(<ins>empleado, depto</ins>, desde, emp_planta) · empleado → Empleados, depto → Departamentos, emp_planta → De_planta

La solución está en [`unidad-3-empleados.sql`](../sql/modelos/unidad-3-empleados.sql). Las acciones van en cada clave foránea:

```sql
CREATE TABLE Practican (
    padre      INTEGER     NOT NULL,
    hijo       VARCHAR(50) NOT NULL,
    disciplina VARCHAR(20) NOT NULL REFERENCES Disciplinas (nombre) ON UPDATE CASCADE ON DELETE RESTRICT,
    PRIMARY KEY (padre, hijo, disciplina),
    FOREIGN KEY (padre, hijo) REFERENCES Hijos (padre, nombre) ON UPDATE CASCADE ON DELETE CASCADE
);
```

Borrar un hijo borra lo que practica, pero una disciplina no se puede borrar mientras alguien la practique.
