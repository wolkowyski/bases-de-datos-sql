# Práctica: cuatro esquemas más

36 ejercicios sobre cuatro bases de datos nuevas, tomados de una práctica de la cátedra y de parciales de otros años. Los de fútbol, facturación y recursos humanos se resuelven también en álgebra relacional, o se explica por qué no se puede.

Para correr uno: `py consultar.py musica/01` (en Linux, `python3`).

**[5. Una plataforma de música](#5-una-plataforma-de-música)**

- [5.1 Canciones que empiezan con M](#51-canciones-que-empiezan-con-m)
- [5.2 Reproducciones de junio de 2025](#52-reproducciones-de-junio-de-2025)
- [5.3 Canciones por género](#53-canciones-por-género)
- [5.4 Las tres más reproducidas](#54-las-tres-más-reproducidas)
- [5.5 Géneros con más de cinco reproducciones](#55-géneros-con-más-de-cinco-reproducciones)
- [5.6 Reproducciones por mes](#56-reproducciones-por-mes)
- [5.7 Etiqueta de las que no tienen álbum](#57-etiqueta-de-las-que-no-tienen-álbum)
- [5.8 Más largas que el promedio](#58-más-largas-que-el-promedio)
- [5.9 Canciones nunca reproducidas](#59-canciones-nunca-reproducidas)
- [5.10 Usuarios que escuchan más que el promedio](#510-usuarios-que-escuchan-más-que-el-promedio)

**[6. Una liga de fútbol](#6-una-liga-de-fútbol)**

- [6.1 Entrenadores con más de cinco años en su equipo](#61-entrenadores-con-más-de-cinco-años-en-su-equipo)
- [6.2 Más de cuatro años seguidos en el Deportivo Cali](#62-más-de-cuatro-años-seguidos-en-el-deportivo-cali)
- [6.3 Jugadores de equipos con un entrenador que pasó por Bogotá](#63-jugadores-de-equipos-con-un-entrenador-que-pasó-por-bogotá)
- [6.4 Entrenadores del club donde juega el más grande](#64-entrenadores-del-club-donde-juega-el-más-grande)
- [6.5 Futbolistas con más de cinco equipos](#65-futbolistas-con-más-de-cinco-equipos)
- [6.6 Jugadores que no pasaron por el América](#66-jugadores-que-no-pasaron-por-el-américa)
- [6.7 Quienes pasaron por todos los equipos](#67-quienes-pasaron-por-todos-los-equipos)
- [6.8 La mayor cantidad de temporadas en un club](#68-la-mayor-cantidad-de-temporadas-en-un-club)
- [6.9 Entrenadores de todos los equipos de Costa Sur](#69-entrenadores-de-todos-los-equipos-de-costa-sur)
- [6.10 El club con menos jugadores](#610-el-club-con-menos-jugadores)

**[7. Stock y facturación](#7-stock-y-facturación)**

- [7.1 Clientes con IVA del 11 % en 2020](#71-clientes-con-iva-del-11--en-2020)
- [7.2 Pueblos con vendedor y cliente](#72-pueblos-con-vendedor-y-cliente)
- [7.3 Artículos con al menos diez ventas en julio](#73-artículos-con-al-menos-diez-ventas-en-julio)
- [7.4 Vendedores con ventas en todos los meses de 2019](#74-vendedores-con-ventas-en-todos-los-meses-de-2019)
- [7.5 Artículos con descuento sobre el promedio](#75-artículos-con-descuento-sobre-el-promedio)
- [7.6 La mayor cantidad de facturas de un vendedor](#76-la-mayor-cantidad-de-facturas-de-un-vendedor)
- [7.7 Los diez más vendidos del semestre](#77-los-diez-más-vendidos-del-semestre)
- [7.8 Jefes con gente en todos los pueblos](#78-jefes-con-gente-en-todos-los-pueblos)

**[8. Recursos humanos](#8-recursos-humanos)**

- [8.a Empleados de I+D y de Innovación Productiva](#8a-empleados-de-id-y-de-innovación-productiva)
- [8.b Gerentes con todo sobre 10.000.000](#8b-gerentes-con-todo-sobre-10000000)
- [8.c Gerentes con el mayor presupuesto](#8c-gerentes-con-el-mayor-presupuesto)
- [8.d Administradores que controlan más de 15.000.000](#8d-administradores-que-controlan-más-de-15000000)
- [8.e Empleados que pasaron por todos los departamentos](#8e-empleados-que-pasaron-por-todos-los-departamentos)
- [8.f Todo sobre 10.000.000 y algo bajo 15.000.000](#8f-todo-sobre-10000000-y-algo-bajo-15000000)
- [8.g Quienes empezaron en Ventas en el primer semestre de 2020](#8g-quienes-empezaron-en-ventas-en-el-primer-semestre-de-2020)
- [8.h Departamentos sin administrador](#8h-departamentos-sin-administrador)

**[Preguntas de teoría](#preguntas-de-teoría)**

## 5. Una plataforma de música

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-musica-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-musica-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-musica-dark.svg">
  <img src="img/er-musica-light.svg" alt="Cada Cancion es de un Artista. Cada Reproduccion es de un Usuario y de una Cancion" width="100%">
</picture>

Cada reproducción dice quién escuchó qué canción, cuándo y en qué dispositivo. El año de debut, el álbum y el dispositivo pueden ser desconocidos, y en ese caso son `NULL`.

- **Artista**(<ins>id_artista</ins>, nombre, pais, anio_debut)
- **Usuario**(<ins>id_usuario</ins>, nombre, email, provincia, plan, fecha_alta)
- **Cancion**(<ins>id_cancion</ins>, titulo, id_artista, genero, duracion_seg, anio, album) · id_artista → Artista
- **Reproduccion**(<ins>id_reproduccion</ins>, id_usuario, id_cancion, fecha_hora, dispositivo, segundos_escuchados) · id_usuario → Usuario, id_cancion → Cancion

[`esquema.sql`](../sql/musica/esquema.sql) · [`datos.sql`](../sql/musica/datos.sql)

### 5.1 Canciones que empiezan con M

> Liste el título de las canciones que empiezan con la letra M.

En `LIKE`, `%` es cualquier cantidad de letras. Con `'%M%'` saldrían las que tienen una M en cualquier parte.

```sql
SELECT titulo
FROM Cancion
WHERE titulo LIKE 'M%';
```

```text
 titulo
 -------------
 Madrugada
 Marea
 Monte adentro
 (3 filas)
```

[`01.sql`](../sql/musica/consultas/01.sql)

### 5.2 Reproducciones de junio de 2025

> Muestre cuántas reproducciones hubo durante junio de 2025.

Desde el primer día del mes y hasta antes del primero del siguiente. Con `BETWEEN '2025-06-01' AND '2025-06-30'` se perdería casi todo el día 30, porque la columna tiene hora.

```sql
SELECT COUNT(*) AS reproducciones
FROM Reproduccion
WHERE fecha_hora >= '2025-06-01' AND fecha_hora < '2025-07-01';
```

```text
 reproducciones
 --------------
 9
 (1 fila)
```

[`02.sql`](../sql/musica/consultas/02.sql)

### 5.3 Canciones por género

> Indique cuántas canciones hay de cada género, de mayor a menor.

Un grupo por género. `ORDER BY` ordena por el conteo y, si empatan, por nombre.

```sql
SELECT genero, COUNT(*) AS canciones
FROM Cancion
GROUP BY genero
ORDER BY canciones DESC, genero;
```

```text
 genero      | canciones
 ------------+----------
 Pop         | 4
 Chamamé     | 3
 Rock        | 3
 Electrónica | 1
 (4 filas)
```

[`03.sql`](../sql/musica/consultas/03.sql)

### 5.4 Las tres más reproducidas

> Liste las tres canciones más reproducidas, con su título y su cantidad de reproducciones.

`LIMIT` corta después de ordenar. Se agrupa por el número de la canción y no solo por el título, porque dos canciones pueden llamarse igual.

```sql
SELECT c.titulo, COUNT(*) AS reproducciones
FROM Cancion c
INNER JOIN Reproduccion r ON c.id_cancion = r.id_cancion
GROUP BY c.id_cancion, c.titulo
ORDER BY reproducciones DESC, c.titulo
LIMIT 3;
```

```text
 titulo    | reproducciones
 ----------+---------------
 Madrugada | 4
 Marea     | 4
 Barro     | 3
 (3 filas)
```

[`04.sql`](../sql/musica/consultas/04.sql)

### 5.5 Géneros con más de cinco reproducciones

> Muestre los géneros con más de cinco reproducciones en total, junto a ese total.

La condición es sobre el total de cada grupo, así que va en `HAVING`. Rock tiene justo cinco y no entra.

```sql
SELECT c.genero, COUNT(*) AS reproducciones
FROM Cancion c
INNER JOIN Reproduccion r ON c.id_cancion = r.id_cancion
GROUP BY c.genero
HAVING COUNT(*) > 5;
```

```text
 genero  | reproducciones
 --------+---------------
 Chamamé | 6
 Pop     | 6
 (2 filas)
```

[`05.sql`](../sql/musica/consultas/05.sql)

### 5.6 Reproducciones por mes

> Indique la cantidad de reproducciones de cada mes, con el formato AAAA- MM.

Los siete primeros caracteres de la fecha son el año y el mes. Se agrupa por eso mismo.

```sql
SELECT SUBSTR(CAST(fecha_hora AS VARCHAR(19)), 1, 7) AS mes, COUNT(*) AS reproducciones
FROM Reproduccion
GROUP BY SUBSTR(CAST(fecha_hora AS VARCHAR(19)), 1, 7)
ORDER BY mes;
```

```text
 mes     | reproducciones
 --------+---------------
 2025-05 | 2
 2025-06 | 9
 2025-07 | 6
 (3 filas)
```

[`06.sql`](../sql/musica/consultas/06.sql)

### 5.7 Etiqueta de las que no tienen álbum

> Para las canciones sin álbum cargado, arme una etiqueta con la forma "Artista - Título (sin álbum)".

`||` une textos. Para preguntar por un dato desconocido va `IS NULL`: `album = NULL` no da verdadero nunca.

```sql
SELECT a.nombre || ' - ' || c.titulo || ' (sin álbum)' AS etiqueta
FROM Cancion c
INNER JOIN Artista a ON c.id_artista = a.id_artista
WHERE c.album IS NULL;
```

```text
 etiqueta
 -------------------------------------------
 Los Litoraleños - Monte adentro (sin álbum)
 Mora Vidal - Otra vuelta (sin álbum)
 Río Adentro - Kilómetro mil (sin álbum)
 (3 filas)
```

[`07.sql`](../sql/musica/consultas/07.sql)

### 5.8 Más largas que el promedio

> Liste las canciones que duran más que el promedio de todo el catálogo.

Un promedio no se puede comparar en el `WHERE` de la misma consulta. Se calcula en una subconsulta, una sola vez.

```sql
SELECT titulo, duracion_seg
FROM Cancion
WHERE duracion_seg > (SELECT AVG(duracion_seg) FROM Cancion);
```

```text
 titulo        | duracion_seg
 --------------+-------------
 Barro         | 300
 Monte adentro | 260
 Otra vuelta   | 240
 Sur           | 400
 (4 filas)
```

[`08.sql`](../sql/musica/consultas/08.sql)

### 5.9 Canciones nunca reproducidas

> Liste las canciones que nunca se reprodujeron.

No existe ninguna reproducción de esa canción.

```sql
SELECT c.titulo
FROM Cancion c
WHERE NOT EXISTS (
    SELECT 1
    FROM Reproduccion r
    WHERE r.id_cancion = c.id_cancion
);
```

```text
 titulo
 -----------
 Al margen
 Domingo
 Otra vuelta
 Sur
 (4 filas)
```

[`09.sql`](../sql/musica/consultas/09.sql)

### 5.10 Usuarios que escuchan más que el promedio

> Liste los usuarios con más reproducciones que el promedio de reproducciones por usuario.

El promedio por usuario es el total de reproducciones dividido la cantidad de usuarios. Elsa cuenta aunque no haya escuchado nada: son 17 entre 5, o sea 3,4. Sin ella serían 4,25 y quedaría solo Ana.

```sql
SELECT u.nombre, COUNT(*) AS reproducciones
FROM Usuario u
INNER JOIN Reproduccion r ON u.id_usuario = r.id_usuario
GROUP BY u.id_usuario, u.nombre
HAVING COUNT(*) > (SELECT COUNT(*) FROM Reproduccion) * 1.0 / (SELECT COUNT(*) FROM Usuario);
```

```text
 nombre | reproducciones
 -------+---------------
 Ana    | 6
 Bruno  | 4
 Carla  | 4
 (3 filas)
```

[`10.sql`](../sql/musica/consultas/10.sql)

## 6. Una liga de fútbol

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-futbol-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-futbol-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-futbol-dark.svg">
  <img src="img/er-futbol-light.svg" alt="Jugador y Equipo se vinculan por JugoEn, y Entrenador y Equipo por Dirigio, con el año en que empezó y las temporadas" width="100%">
</picture>

Un jugador puede volver a un equipo donde ya estuvo, y por eso el año en que empezó es parte de la clave de `JugoEn`. Mientras sigue en el equipo, `temporadas` es `NULL`. Las preguntas se hacen en 2019.

- **Equipo**(<ins>noEquipo</ins>, ciudad, nombre)
- **Jugador**(<ins>noJugador</ins>, nombre, edad)
- **Entrenador**(<ins>nombre</ins>, telefono, direccion)
- **JugoEn**(<ins>noEquipo, noJugador, añoDesde</ins>, temporadas) · noEquipo → Equipo, noJugador → Jugador
- **Dirigio**(<ins>nombre, noEquipo, añoDesde</ins>, temporadas) · nombre → Entrenador, noEquipo → Equipo

[`esquema.sql`](../sql/futbol/esquema.sql) · [`datos.sql`](../sql/futbol/datos.sql)

### 6.1 Entrenadores con más de cinco años en su equipo

> Nombre y teléfono de los entrenadores que dirigen a su equipo actual desde hace más de cinco años.

El equipo actual es el que tiene `temporadas` en `NULL`. Krause lleva exactamente cinco años, así que no entra.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \sigma_{temporadas \text{ es nulo} \,\land\, 2019 - \text{añoDesde} > 5}(\text{Dirigio}) \\
&\pi_{nombre,\,telefono}(\text{Entrenador} \bowtie A)
\end{aligned}
```

**En SQL**

```sql
SELECT DISTINCT e.nombre, e.telefono
FROM Entrenador e
INNER JOIN Dirigio d ON e.nombre = d.nombre
WHERE d.temporadas IS NULL
  AND 2019 - d.añoDesde > 5;
```

```text
 nombre | telefono
 -------+---------
 Ibarra | 555-0101
 Luna   | 555-0104
 (2 filas)
```

[`01.sql`](../sql/futbol/consultas/01.sql)

### 6.2 Más de cuatro años seguidos en el Deportivo Cali

> Nombre de los jugadores que jugaron, o juegan, en el Deportivo Cali durante más de cuatro años seguidos.

Para una etapa terminada se usan sus temporadas. Para la actual, los años que pasaron: `COALESCE` toma el primer valor que no es `NULL`.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \pi_{noEquipo}\big(\sigma_{nombre=\text{'Deportivo Cali'}}(\text{Equipo})\big) \\
B &\leftarrow \sigma_{temporadas > 4 \,\lor\, (temporadas \text{ es nulo} \,\land\, 2019 - \text{añoDesde} > 4)}(\text{JugoEn}) \\
&\pi_{nombre}\big(\text{Jugador} \bowtie \pi_{noJugador}(A \bowtie B)\big)
\end{aligned}
```

**En SQL**

```sql
SELECT DISTINCT j.nombre
FROM Jugador j
INNER JOIN JugoEn je ON j.noJugador = je.noJugador
INNER JOIN Equipo e ON je.noEquipo = e.noEquipo
WHERE e.nombre = 'Deportivo Cali'
  AND COALESCE(je.temporadas, 2019 - je.añoDesde) > 4;
```

```text
 nombre
 -------
 Benítez
 Escobar
 (2 filas)
```

[`02.sql`](../sql/futbol/consultas/02.sql)

### 6.3 Jugadores de equipos con un entrenador que pasó por Bogotá

> Nombre de los jugadores que estuvieron en un equipo dirigido alguna vez por un entrenador que también dirigió a algún equipo de Bogotá.

Se lee desde el final: los equipos de Bogotá, quiénes los dirigieron, qué otros equipos dirigieron ellos y quiénes jugaron ahí. Alcanza con que el entrenador haya pasado por los dos, aunque no haya sido en la misma época.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \pi_{noEquipo}\big(\sigma_{ciudad=\text{'Bogotá'}}(\text{Equipo})\big) \\
B &\leftarrow \pi_{nombre}(A \bowtie \text{Dirigio}) \\
C &\leftarrow \pi_{noEquipo}(B \bowtie \text{Dirigio}) \\
&\pi_{nombre}\big(\text{Jugador} \bowtie \pi_{noJugador}(C \bowtie \text{JugoEn})\big)
\end{aligned}
```

**En SQL**

```sql
SELECT DISTINCT j.nombre
FROM Jugador j
INNER JOIN JugoEn je ON j.noJugador = je.noJugador
WHERE je.noEquipo IN (
    SELECT d.noEquipo
    FROM Dirigio d
    WHERE d.nombre IN (
        SELECT d2.nombre
        FROM Dirigio d2
        INNER JOIN Equipo e ON d2.noEquipo = e.noEquipo
        WHERE e.ciudad = 'Bogotá'
    )
);
```

```text
 nombre
 -------
 Acosta
 Benítez
 Cardozo
 Duarte
 Escobar
 Gómez
 (6 filas)
```

[`03.sql`](../sql/futbol/consultas/03.sql)

### 6.4 Entrenadores del club donde juega el más grande

> Nombre de los entrenadores que dirigieron al club donde juega el futbolista de mayor edad.

«Donde juega» es el equipo actual. Cardozo pasó por otros dos, y sus entrenadores no cuentan. En álgebra, el mayor es el que no es menor que ningún otro.

**En álgebra**

```math
\begin{aligned}
J_1 &\leftarrow \rho_{(j_1,\ edad_1)}(\pi_{noJugador,\,edad}(\text{Jugador})) \\
J_2 &\leftarrow \rho_{(j_2,\ edad_2)}(\pi_{noJugador,\,edad}(\text{Jugador})) \\
M &\leftarrow \pi_{noJugador}(\text{Jugador}) - \pi_{j_1}(J_1 \bowtie_{edad_1 < edad_2} J_2) \\
A &\leftarrow \pi_{noEquipo}\big(M \bowtie \sigma_{temporadas \text{ es nulo}}(\text{JugoEn})\big) \\
&\pi_{nombre}(A \bowtie \text{Dirigio})
\end{aligned}
```

**En SQL**

```sql
SELECT DISTINCT d.nombre
FROM Dirigio d
INNER JOIN JugoEn je ON d.noEquipo = je.noEquipo
INNER JOIN Jugador j ON je.noJugador = j.noJugador
WHERE je.temporadas IS NULL
  AND j.edad = (SELECT MAX(edad) FROM Jugador);
```

```text
 nombre
 ------
 Ibarra
 Juárez
 (2 filas)
```

[`04.sql`](../sql/futbol/consultas/04.sql)

### 6.5 Futbolistas con más de cinco equipos

> Nombre de los futbolistas que jugaron en más de cinco equipos.

Se cuentan equipos distintos: Gómez tiene seis filas y cinco equipos, porque volvió a uno. En álgebra se puede porque el número es fijo: más de cinco es al menos seis, o sea seis copias con el mismo jugador y equipos distintos.

**En álgebra**

```math
\begin{aligned}
C_k &\leftarrow \rho_{(j_k,\ e_k)}(\pi_{noJugador,\,noEquipo}(\text{JugoEn})) \qquad k = 1, \dots, 6 \\
S &\leftarrow C_1 \bowtie_{j_1 = j_2 \,\land\, e_1 < e_2} C_2 \bowtie \dots \bowtie_{j_5 = j_6 \,\land\, e_5 < e_6} C_6 \\
&\pi_{nombre}\big(\text{Jugador} \bowtie \rho_{(noJugador)}(\pi_{j_1}(S))\big)
\end{aligned}
```

**En SQL**

```sql
SELECT j.nombre
FROM Jugador j
INNER JOIN JugoEn je ON j.noJugador = je.noJugador
GROUP BY j.noJugador, j.nombre
HAVING COUNT(DISTINCT je.noEquipo) > 5;
```

```text
 nombre
 ------
 Acosta
 (1 fila)
```

[`05.sql`](../sql/futbol/consultas/05.sql)

### 6.6 Jugadores que no pasaron por el América

> Nombre de los jugadores que no jugaron en el América.

La pregunta es sobre el jugador y no sobre cada fila. Con `WHERE nombre <> 'América'` saldría Acosta, que jugó ahí y también en otros. Ferro no jugó en ningún lado, así que cumple.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \pi_{noJugador}\big(\text{JugoEn} \bowtie \pi_{noEquipo}(\sigma_{nombre=\text{'América'}}(\text{Equipo}))\big) \\
&\pi_{nombre}\big(\text{Jugador} \bowtie (\pi_{noJugador}(\text{Jugador}) - A)\big)
\end{aligned}
```

**En SQL**

```sql
SELECT j.nombre
FROM Jugador j
WHERE NOT EXISTS (
    SELECT 1
    FROM JugoEn je
    INNER JOIN Equipo e ON je.noEquipo = e.noEquipo
    WHERE je.noJugador = j.noJugador AND e.nombre = 'América'
);
```

```text
 nombre
 -------
 Benítez
 Cardozo
 Escobar
 Ferro
 Gómez
 (5 filas)
```

[`06.sql`](../sql/futbol/consultas/06.sql)

### 6.7 Quienes pasaron por todos los equipos

> Nombre de los jugadores y de los entrenadores que pasaron por todos los equipos.

Dos divisiones, una para los jugadores y otra para los entrenadores, y la unión de los nombres.

**En álgebra**

```math
\begin{aligned}
E &\leftarrow \pi_{noEquipo}(\text{Equipo}) \\
A &\leftarrow \pi_{noJugador,\,noEquipo}(\text{JugoEn}) \div E \\
B &\leftarrow \pi_{nombre,\,noEquipo}(\text{Dirigio}) \div E \\
&\pi_{nombre}(\text{Jugador} \bowtie A) \cup B
\end{aligned}
```

**En SQL**

```sql
SELECT j.nombre
FROM Jugador j
WHERE NOT EXISTS (
    SELECT e.noEquipo FROM Equipo e
    EXCEPT
    SELECT je.noEquipo FROM JugoEn je WHERE je.noJugador = j.noJugador
)
UNION
SELECT en.nombre
FROM Entrenador en
WHERE NOT EXISTS (
    SELECT e.noEquipo FROM Equipo e
    EXCEPT
    SELECT d.noEquipo FROM Dirigio d WHERE d.nombre = en.nombre
);
```

```text
 nombre
 ------
 Acosta
 Ibarra
 (2 filas)
```

[`07.sql`](../sql/futbol/consultas/07.sql)

### 6.8 La mayor cantidad de temporadas en un club

> Para los entrenadores con más de diez años de experiencia acumulada, su nombre y la mayor cantidad de temporadas que dirigieron a un mismo club.

Son dos niveles. Primero se suman las temporadas de cada entrenador en cada club, y después se busca el total y el máximo de cada uno. Krause dirigió dos veces al mismo equipo, y esas etapas se suman. Juárez llega justo a diez y no entra.

**En álgebra no se puede:** hace falta sumar, y no hay funciones de agregación.

```sql
WITH PorClub AS (
    SELECT nombre, noEquipo, SUM(COALESCE(temporadas, 2019 - añoDesde)) AS en_el_club
    FROM Dirigio
    GROUP BY nombre, noEquipo
)
SELECT nombre, MAX(en_el_club) AS mayor_en_un_club
FROM PorClub
GROUP BY nombre
HAVING SUM(en_el_club) > 10;
```

```text
 nombre | mayor_en_un_club
 -------+-----------------
 Ibarra | 7
 Krause | 11
 (2 filas)
```

[`08.sql`](../sql/futbol/consultas/08.sql)

### 6.9 Entrenadores de todos los equipos de Costa Sur

> Nombre de los entrenadores que dirigieron a todos los equipos de la ciudad de Costa Sur.

La división del 6.7, y el divisor tiene solo los equipos de esa ciudad.

**En álgebra**

```math
\begin{aligned}
S &\leftarrow \pi_{noEquipo}\big(\sigma_{ciudad=\text{'Costa Sur'}}(\text{Equipo})\big) \\
&\pi_{nombre,\,noEquipo}(\text{Dirigio}) \div S
\end{aligned}
```

**En SQL**

```sql
SELECT en.nombre
FROM Entrenador en
WHERE NOT EXISTS (
    SELECT e.noEquipo FROM Equipo e WHERE e.ciudad = 'Costa Sur'
    EXCEPT
    SELECT d.noEquipo FROM Dirigio d WHERE d.nombre = en.nombre
);
```

```text
 nombre
 ------
 Ibarra
 Juárez
 (2 filas)
```

[`09.sql`](../sql/futbol/consultas/09.sql)

### 6.10 El club con menos jugadores

> Indique cuál es el club por el que pasaron menos jugadores, y cuántos fueron.

`LEFT JOIN` conserva a un club sin jugadores, que tendría 0 y sería la respuesta. Hay un empate, y salen los dos.

**En álgebra no se puede:** hay que contar y comparar cantidades que dependen de los datos.

```sql
WITH JugadoresPorClub AS (
    SELECT e.noEquipo, e.nombre, COUNT(DISTINCT je.noJugador) AS jugadores
    FROM Equipo e
    LEFT JOIN JugoEn je ON e.noEquipo = je.noEquipo
    GROUP BY e.noEquipo, e.nombre
)
SELECT nombre, jugadores
FROM JugadoresPorClub
WHERE jugadores = (SELECT MIN(jugadores) FROM JugadoresPorClub);
```

```text
 nombre      | jugadores
 ------------+----------
 América     | 2
 Unión Norte | 2
 (2 filas)
```

[`10.sql`](../sql/futbol/consultas/10.sql)

## 7. Stock y facturación

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-facturacion-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-facturacion-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-facturacion-dark.svg">
  <img src="img/er-facturacion-light.svg" alt="Clientes y vendedores viven en pueblos. Cada factura es de un cliente y de un vendedor, y tiene líneas con artículos" width="100%">
</picture>

Una factura tiene un cliente, un vendedor y una o más líneas, con un artículo cada una. El descuento de la línea es distinto del de la factura. Cada vendedor puede tener un jefe, que es otro vendedor.

- **Provincias**(<ins>codpro</ins>, nombre)
- **Pueblos**(<ins>codpue</ins>, nombre, codpro) · codpro → Provincias
- **Clientes**(<ins>codcli</ins>, nombre, direccion, codpostal, codpue) · codpue → Pueblos
- **Vendedores**(<ins>codven</ins>, nombre, direccion, codpostal, codpue, codjefe) · codpue → Pueblos, codjefe → Vendedores
- **Articulos**(<ins>codart</ins>, descrip, precio, stock, stockmin)
- **Facturas**(<ins>codfac</ins>, fecha, codcli, codven, iva, dto) · codcli → Clientes, codven → Vendedores
- **Lineas_fac**(<ins>codfac, linea</ins>, cant, codart, precio, dto) · codfac → Facturas, codart → Articulos

[`esquema.sql`](../sql/facturacion/esquema.sql) · [`datos.sql`](../sql/facturacion/datos.sql)

### 7.1 Clientes con IVA del 11 % en 2020

> Nombre de los clientes a los que se les hizo alguna factura con un IVA del 11 % durante 2020.

`fecha` no tiene hora, así que `BETWEEN` toma los dos extremos completos.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \sigma_{iva=11 \,\land\, fecha \geq \text{'2020-01-01'} \,\land\, fecha \leq \text{'2020-12-31'}}(\text{Facturas}) \\
&\pi_{nombre}\big(\text{Clientes} \bowtie \pi_{codcli}(A)\big)
\end{aligned}
```

**En SQL**

```sql
SELECT DISTINCT c.nombre
FROM Clientes c
INNER JOIN Facturas f ON c.codcli = f.codcli
WHERE f.iva = 11
  AND f.fecha BETWEEN '2020-01-01' AND '2020-12-31';
```

```text
 nombre
 -----------
 Almacén Sol
 Casa Norte
 (2 filas)
```

[`01.sql`](../sql/facturacion/consultas/01.sql)

### 7.2 Pueblos con vendedor y cliente

> Código y nombre de los pueblos donde viven al menos un vendedor y un cliente.

Son dos preguntas de sí o no, y `EXISTS` responde eso sin multiplicar filas.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \pi_{codpue}(\text{Vendedores}) \cap \pi_{codpue}(\text{Clientes}) \\
&\pi_{codpue,\,nombre}(\text{Pueblos} \bowtie A)
\end{aligned}
```

**En SQL**

```sql
SELECT p.codpue, p.nombre
FROM Pueblos p
WHERE EXISTS (SELECT 1 FROM Vendedores v WHERE v.codpue = p.codpue)
  AND EXISTS (SELECT 1 FROM Clientes c WHERE c.codpue = p.codpue);
```

```text
 codpue | nombre
 -------+-------------
 1      | Barranqueras
 2      | Villa Ángela
 4      | Oberá
 (3 filas)
```

[`02.sql`](../sql/facturacion/consultas/02.sql)

### 7.3 Artículos con al menos diez ventas en julio

> Código y descripción de los artículos con al menos diez ventas en julio de 2020.

Una venta es una factura donde está el artículo. La bisagra aparece en diez líneas y en nueve facturas, porque una la tiene dos veces. En álgebra se puede, porque diez es un número fijo: son diez copias.

**En álgebra**

```math
\begin{aligned}
J &\leftarrow \pi_{codfac}\big(\sigma_{fecha \geq \text{'2020-07-01'} \,\land\, fecha \leq \text{'2020-07-31'}}(\text{Facturas})\big) \\
P &\leftarrow \pi_{codart,\,codfac}(\text{Lineas}\_\text{fac}) \bowtie J \\
C_k &\leftarrow \rho_{(a_k,\ f_k)}(P) \qquad k = 1, \dots, 10 \\
S &\leftarrow C_1 \bowtie_{a_1 = a_2 \,\land\, f_1 < f_2} C_2 \bowtie \dots \bowtie_{a_9 = a_{10} \,\land\, f_9 < f_{10}} C_{10} \\
&\pi_{codart,\,descrip}\big(\text{Articulos} \bowtie \rho_{(codart)}(\pi_{a_1}(S))\big)
\end{aligned}
```

**En SQL**

```sql
SELECT a.codart, a.descrip
FROM Articulos a
INNER JOIN Lineas_fac l ON a.codart = l.codart
INNER JOIN Facturas f ON l.codfac = f.codfac
WHERE f.fecha BETWEEN '2020-07-01' AND '2020-07-31'
GROUP BY a.codart, a.descrip
HAVING COUNT(DISTINCT f.codfac) >= 10;
```

```text
 codart | descrip
 -------+--------
 1      | Candado
 (1 fila)
```

[`03.sql`](../sql/facturacion/consultas/03.sql)

### 7.4 Vendedores con ventas en todos los meses de 2019

> Nombre de los vendedores que hicieron ventas en todos los meses de 2019.

Una división contando: los meses distintos tienen que ser doce. En álgebra se arma el conjunto de los que vendieron en cada mes y se intersecan los doce.

**En álgebra**

```math
\begin{aligned}
M_k &\leftarrow \pi_{codven}\big(\sigma_{fecha \text{ en el mes } k \text{ de 2019}}(\text{Facturas})\big) \qquad k = 1, \dots, 12 \\
&\pi_{nombre}\big(\text{Vendedores} \bowtie (M_1 \cap M_2 \cap \dots \cap M_{12})\big)
\end{aligned}
```

**En SQL**

```sql
SELECT v.nombre
FROM Vendedores v
INNER JOIN Facturas f ON v.codven = f.codven
WHERE f.fecha BETWEEN '2019-01-01' AND '2019-12-31'
GROUP BY v.codven, v.nombre
HAVING COUNT(DISTINCT SUBSTR(CAST(f.fecha AS VARCHAR(10)), 6, 2)) = 12;
```

```text
 nombre
 ------
 Hugo
 (1 fila)
```

[`04.sql`](../sql/facturacion/consultas/04.sql)

### 7.5 Artículos con descuento sobre el promedio

> Código y descripción de los artículos vendidos alguna vez con un descuento mayor que el promedio.

El descuento del artículo es el de la línea, y se compara con el promedio de todas las líneas.

**En álgebra no se puede:** hace falta un promedio, y no hay funciones de agregación.

```sql
SELECT DISTINCT a.codart, a.descrip
FROM Articulos a
INNER JOIN Lineas_fac l ON a.codart = l.codart
WHERE l.dto > (SELECT AVG(dto) FROM Lineas_fac);
```

```text
 codart | descrip
 -------+--------
 3      | Tarugo
 4      | Taladro
 7      | Pincel
 8      | Enchufe
 (4 filas)
```

[`05.sql`](../sql/facturacion/consultas/05.sql)

### 7.6 La mayor cantidad de facturas de un vendedor

> Muestre la mayor cantidad de facturas hechas por un mismo vendedor.

Es el máximo de un conteo. `MAX(COUNT(*))` no se permite, así que el conteo va adentro, en una subconsulta.

**En álgebra no se puede:** hay que contar y comparar cantidades que dependen de los datos.

```sql
SELECT MAX(cantidad) AS maximo
FROM (
    SELECT COUNT(*) AS cantidad
    FROM Facturas
    GROUP BY codven
) AS por_vendedor;
```

```text
 maximo
 ------
 12
 (1 fila)
```

[`06.sql`](../sql/facturacion/consultas/06.sql)

### 7.7 Los diez más vendidos del semestre

> Ranking de los diez productos más vendidos en el primer semestre de 2020, con el nombre y la cantidad vendida.

«Más vendidos» es por cantidad de unidades, así que se suma `cant` y no se cuentan líneas. El candado vendió más que todos en julio, pero en el semestre queda décimo.

**En álgebra no se puede:** hace falta sumar, y no hay funciones de agregación. Tampoco hay un orden: una relación es un conjunto.

```sql
SELECT a.descrip, SUM(l.cant) AS vendidos
FROM Articulos a
INNER JOIN Lineas_fac l ON a.codart = l.codart
INNER JOIN Facturas f ON l.codfac = f.codfac
WHERE f.fecha BETWEEN '2020-01-01' AND '2020-06-30'
GROUP BY a.codart, a.descrip
ORDER BY vendidos DESC, a.descrip
LIMIT 10;
```

```text
 descrip        | vendidos
 ---------------+---------
 Lija           | 20
 Pincel         | 15
 Tarugo         | 13
 Taladro        | 12
 Cinta          | 11
 Enchufe        | 9
 Bisagra        | 8
 Martillo       | 7
 Destornillador | 6
 Candado        | 5
 (10 filas)
```

[`07.sql`](../sql/facturacion/consultas/07.sql)

### 7.8 Jefes con gente en todos los pueblos

> Nombre de los jefes que tienen vendedores en todos los pueblos de Corrientes y del Chaco.

Una división: a los pueblos de las dos provincias se les sacan los pueblos donde vive alguien a cargo de ese jefe. Si no queda ninguno, los tiene todos.

**En álgebra**

```math
\begin{aligned}
P &\leftarrow \pi_{codpro}\big(\sigma_{nombre=\text{'Corrientes'} \,\lor\, nombre=\text{'Chaco'}}(\text{Provincias})\big) \\
S &\leftarrow \pi_{codpue}\big(P \bowtie \pi_{codpue,\,codpro}(\text{Pueblos})\big) \\
J &\leftarrow \rho_{(codven,\ codpue)}(\pi_{codjefe,\,codpue}(\text{Vendedores})) \div S \\
&\pi_{nombre}(\text{Vendedores} \bowtie J)
\end{aligned}
```

**En SQL**

```sql
SELECT j.nombre
FROM Vendedores j
WHERE NOT EXISTS (
    SELECT p.codpue
    FROM Pueblos p
    INNER JOIN Provincias pr ON p.codpro = pr.codpro
    WHERE pr.nombre IN ('Corrientes', 'Chaco')
    EXCEPT
    SELECT v.codpue FROM Vendedores v WHERE v.codjefe = j.codven
);
```

```text
 nombre
 ------
 Rosa
 (1 fila)
```

[`08.sql`](../sql/facturacion/consultas/08.sql)

## 8. Recursos humanos

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-rrhh-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-rrhh-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-rrhh-dark.svg">
  <img src="img/er-rrhh-light.svg" alt="Empleados y Departamentos se vinculan por TrabajanEn, con las fechas, y por Administra: un departamento tiene a lo sumo un administrador" width="100%">
</picture>

`TrabajanEn` guarda la historia: `hasta` es `NULL` para quien sigue en el departamento. Un departamento puede no tener administrador, y un empleado puede administrar varios.

- **Empleados**(<ins>ide</ins>, enombre, fecha_nacimiento, salario)
- **Departamentos**(<ins>idd</ins>, dnombre, presupuesto, idadm) · idadm → Empleados
- **TrabajanEn**(<ins>ide, idd, desde</ins>, hasta) · ide → Empleados, idd → Departamentos

[`esquema.sql`](../sql/rrhh/esquema.sql) · [`datos.sql`](../sql/rrhh/datos.sql)

### 8.a Empleados de I+D y de Innovación Productiva

> Liste el nombre y el salario de los empleados que trabajan, o trabajaron, en I+D y también en Innovación Productiva.

Estar en los dos son dos filas distintas de `TrabajanEn`. Se arma la lista de cada departamento y se piden los que estén en ambas.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \pi_{ide}\big(\text{TrabajanEn} \bowtie \pi_{idd}(\sigma_{dnombre=\text{'I+D'}}(\text{Departamentos}))\big) \\
B &\leftarrow \pi_{ide}\big(\text{TrabajanEn} \bowtie \pi_{idd}(\sigma_{dnombre=\text{'Innovación Productiva'}}(\text{Departamentos}))\big) \\
&\pi_{enombre,\,salario}\big(\text{Empleados} \bowtie (A \cap B)\big)
\end{aligned}
```

**En SQL**

```sql
SELECT E.enombre, E.salario
FROM Empleados E
WHERE E.ide IN (
    SELECT T.ide
    FROM TrabajanEn T JOIN Departamentos D ON T.idd = D.idd
    WHERE D.dnombre = 'I+D'
)
AND E.ide IN (
    SELECT T.ide
    FROM TrabajanEn T JOIN Departamentos D ON T.idd = D.idd
    WHERE D.dnombre = 'Innovación Productiva'
);
```

```text
 enombre | salario
 --------+--------
 Emilia  | 500000
 Fermín  | 550000
 (2 filas)
```

[`a.sql`](../sql/rrhh/consultas/a.sql)

### 8.b Gerentes con todo sobre 10.000.000

> Encuentre los idadm de los gerentes que administran solo departamentos con presupuesto mayor a $10.000.000.

Si el menor de sus presupuestos supera ese valor, todos lo superan. En álgebra se resuelve al revés: a los gerentes se les restan los que tienen alguno que no lo supera.

**En álgebra**

```math
\begin{aligned}
D &\leftarrow \sigma_{idadm \text{ no es nulo}}(\text{Departamentos}) \\
&\pi_{idadm}(D) - \pi_{idadm}\big(\sigma_{presupuesto \leq 10000000}(D)\big)
\end{aligned}
```

**En SQL**

```sql
SELECT idadm
FROM Departamentos
WHERE idadm IS NOT NULL
GROUP BY idadm
HAVING MIN(presupuesto) > 10000000;
```

```text
 idadm
 -----
 1
 3
 (2 filas)
```

[`b.sql`](../sql/rrhh/consultas/b.sql)

### 8.c Gerentes con el mayor presupuesto

> Encuentre los nombres de los gerentes que administran los mayores presupuestos. Si un gerente administra más de un departamento, se suman.

Primero la suma de cada gerente y después quién llega a la más alta. Abril y Bautista empatan. Los departamentos sin administrador se sacan antes, para que no formen un grupo.

**En álgebra no se puede:** hace falta sumar, y no hay funciones de agregación.

```sql
WITH TotalPorGerente AS (
    SELECT idadm, SUM(presupuesto) AS total
    FROM Departamentos
    WHERE idadm IS NOT NULL
    GROUP BY idadm
)
SELECT E.enombre
FROM Empleados E
JOIN TotalPorGerente G ON E.ide = G.idadm
WHERE G.total = (SELECT MAX(total) FROM TotalPorGerente);
```

```text
 enombre
 --------
 Abril
 Bautista
 (2 filas)
```

[`c.sql`](../sql/rrhh/consultas/c.sql)

### 8.d Administradores que controlan más de 15.000.000

> Liste los nombres y las edades de los administradores que controlan más de $15.000.000 de presupuesto en total.

La edad no está guardada, porque cambia sola: se calcula con la fecha de nacimiento y la de hoy. El resultado es el del 27 de diciembre de 2026, el día en que Bautista cumple años y uno antes de que los cumpla Celeste.

**En álgebra no se puede:** hace falta sumar, y no hay funciones de agregación.

```sql
SELECT E.enombre,
       CAST(SUBSTR(CAST(CURRENT_DATE AS VARCHAR(10)), 1, 4) AS INTEGER)
       - CAST(SUBSTR(CAST(E.fecha_nacimiento AS VARCHAR(10)), 1, 4) AS INTEGER)
       - CASE WHEN SUBSTR(CAST(CURRENT_DATE AS VARCHAR(10)), 6, 5)
                 < SUBSTR(CAST(E.fecha_nacimiento AS VARCHAR(10)), 6, 5)
              THEN 1 ELSE 0 END AS edad
FROM Empleados E
WHERE E.ide IN (
    SELECT idadm
    FROM Departamentos
    GROUP BY idadm
    HAVING SUM(presupuesto) > 15000000
);
```

```text
 enombre  | edad
 ---------+-----
 Abril    | 46
 Bautista | 36
 Celeste  | 50
 (3 filas)
```

[`d.sql`](../sql/rrhh/consultas/d.sql)

### 8.e Empleados que pasaron por todos los departamentos

> Busque los empleados que trabajan, o trabajaron, en todos los departamentos y liste sus nombres y salarios.

Una división con doble negación: no queda ningún departamento donde no haya trabajado.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \pi_{ide,\,idd}(\text{TrabajanEn}) \div \pi_{idd}(\text{Departamentos}) \\
&\pi_{enombre,\,salario}(\text{Empleados} \bowtie A)
\end{aligned}
```

**En SQL**

```sql
SELECT E.enombre, E.salario
FROM Empleados E
WHERE NOT EXISTS (
    SELECT D.idd FROM Departamentos D
    EXCEPT
    SELECT T.idd FROM TrabajanEn T WHERE T.ide = E.ide
);
```

```text
 enombre | salario
 --------+--------
 Fermín  | 550000
 (1 fila)
```

[`e.sql`](../sql/rrhh/consultas/e.sql)

### 8.f Todo sobre 10.000.000 y algo bajo 15.000.000

> Encuentre los nombres de los gerentes que administran solo departamentos con presupuestos de más de $10.000.000, pero al menos uno de ellos con presupuesto menor a $15.000.000.

Las dos condiciones miran el presupuesto más chico: si supera los diez millones, todos lo superan, y si no llega a quince, hay al menos uno que no llega.

**En álgebra**

```math
\begin{aligned}
B &\leftarrow \text{el resultado del 8.b} \\
C &\leftarrow \pi_{idadm}\big(\sigma_{presupuesto < 15000000}(\text{Departamentos})\big) \\
&\pi_{enombre}\big(\text{Empleados} \bowtie \rho_{(ide)}(B \cap C)\big)
\end{aligned}
```

**En SQL**

```sql
SELECT E.enombre
FROM Empleados E
JOIN Departamentos D ON E.ide = D.idadm
GROUP BY E.ide, E.enombre
HAVING MIN(D.presupuesto) > 10000000
   AND MIN(D.presupuesto) < 15000000;
```

```text
 enombre
 -------
 Abril
 (1 fila)
```

[`f.sql`](../sql/rrhh/consultas/f.sql)

### 8.g Quienes empezaron en Ventas en el primer semestre de 2020

> Liste los nombres de los empleados que empezaron a trabajar en Ventas en el primer semestre de 2020.

Se mira la fecha en que empezó, `desde`, y no si sigue ahí.

**En álgebra**

```math
\begin{aligned}
A &\leftarrow \pi_{idd}\big(\sigma_{dnombre=\text{'Ventas'}}(\text{Departamentos})\big) \\
B &\leftarrow \sigma_{desde \geq \text{'2020-01-01'} \,\land\, desde \leq \text{'2020-06-30'}}(\text{TrabajanEn}) \\
&\pi_{enombre}\big(\text{Empleados} \bowtie \pi_{ide}(A \bowtie B)\big)
\end{aligned}
```

**En SQL**

```sql
SELECT DISTINCT E.enombre
FROM Empleados E
JOIN TrabajanEn T ON E.ide = T.ide
JOIN Departamentos D ON T.idd = D.idd
WHERE D.dnombre = 'Ventas'
  AND T.desde BETWEEN '2020-01-01' AND '2020-06-30';
```

```text
 enombre
 --------
 Bautista
 Damián
 (2 filas)
```

[`g.sql`](../sql/rrhh/consultas/g.sql)

### 8.h Departamentos sin administrador

> Para los departamentos que no tienen administrador, liste el nombre, el presupuesto y el salario promedio de sus empleados actuales.

La condición `hasta IS NULL` va en el `ON`. En el `WHERE` sacaría a Museo, donde hoy no trabaja nadie: su promedio es `NULL`, porque no hay salarios para promediar.

**En álgebra no se puede:** hace falta un promedio, y no hay funciones de agregación.

```sql
SELECT D.dnombre, D.presupuesto, AVG(E.salario) AS salario_promedio
FROM Departamentos D
LEFT JOIN TrabajanEn T ON D.idd = T.idd AND T.hasta IS NULL
LEFT JOIN Empleados E ON T.ide = E.ide
WHERE D.idadm IS NULL
GROUP BY D.idd, D.dnombre, D.presupuesto;
```

```text
 dnombre | presupuesto | salario_promedio
 --------+-------------+-----------------
 Archivo | 3000000     | 600000
 Museo   | 1000000     | NULL
 (2 filas)
```

[`h.sql`](../sql/rrhh/consultas/h.sql)

## Preguntas de teoría

### T.1 El orden en que se ejecuta un SELECT

> Ordene `FROM`, `GROUP BY`, `HAVING`, `ORDER BY`, `SELECT` y `WHERE` según se ejecutan.

**`FROM`, `WHERE`, `GROUP BY`, `HAVING`, `SELECT`, `ORDER BY`.** Se escribe en otro orden. Explica dos cosas: por qué `WHERE` no puede usar un `COUNT`, que se calcula después, y por qué `ORDER BY` sí puede usar un nombre puesto en el `SELECT`.

### T.2 La reunión natural y los nombres repetidos

> Con `ALOJAMIENTOS(cod_aloj, nombre, dir, tel, cant_habit, contacto)`, `ACTIVIDADES(cod_activ, nombre, descripción, nivel)` y `REALIZA_ACTIV(cod_aloj, cod_activ, fecha)`, ¿qué expresión da el código de los alojamientos que participan de «senderismo»?

```math
\pi_{cod\_aloj}\big(\sigma_{nombre=\text{'senderismo'}}(\text{ACTIVIDADES}) \bowtie \text{REALIZA}\_\text{ACTIV}\big)
```

Las dos relaciones comparten solo `cod_activ`. Si en la reunión se suma `ALOJAMIENTOS`, la expresión deja de servir: `ALOJAMIENTOS` y `ACTIVIDADES` tienen un atributo `nombre`, y la reunión natural pediría que el alojamiento se llame igual que la actividad.

### T.3 Una subconsulta que devuelve un valor

> ¿Qué hace `SELECT item_no FROM ITEM WHERE expiry_date = (SELECT order_date FROM "ORDER" WHERE item_no = 2)`?

Da los ítems que vencen el mismo día en que se hizo la orden del ítem 2. La subconsulta devuelve esa fecha y la consulta de afuera la compara. Si el ítem 2 tuviera varias órdenes, la subconsulta daría varias filas y con `=` hay un error: ahí va `IN`. `ORDER` es una palabra reservada, y por eso lleva comillas.

### T.4 COUNT(*) y COUNT(columna)

> ¿Puede `COUNT(*)` contar menos filas que `COUNT(columna)`?

**No.** `COUNT(*)` cuenta todas las filas y `COUNT(columna)` se saltea las que tienen `NULL` en esa columna. Pueden dar lo mismo, pero el primero nunca es menor.

### T.5 Subconsulta correlacionada

> ¿Qué es una subconsulta correlacionada?

La que usa una columna de la consulta de afuera, así que su resultado cambia con cada fila. Las de `NOT EXISTS` de esta página lo son: `WHERE r.id_cancion = c.id_cancion` mira la canción que se está evaluando.
