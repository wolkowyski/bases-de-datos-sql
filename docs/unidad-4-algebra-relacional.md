# Unidad 4: álgebra relacional

Los cinco ejercicios de la unidad, resueltos paso a paso. Cada expresión está programada en [`algebra/unidad4.py`](../algebra/unidad4.py) y el resultado que se muestra es el que da al correrla sobre los [datos de prueba](unidad-5-sql.md).

- [Ejercicio 1: componer operadores](#ejercicio-1-componer-operadores)
- [Ejercicio 2: tamaño del resultado](#ejercicio-2-tamaño-del-resultado)
- [Ejercicio 3: proveedores y partes](#ejercicio-3-proveedores-y-partes)
- [Ejercicio 4: qué calcula cada expresión](#ejercicio-4-qué-calcula-cada-expresión)
- [Ejercicio 5: vuelos y pilotos](#ejercicio-5-vuelos-y-pilotos)

## Los operadores

| Símbolo | Operación | Qué da |
|:---:|---|---|
| $\sigma$ | Selección | Las tuplas que cumplen una condición |
| $\pi$ | Proyección | Solo los atributos pedidos, sin tuplas repetidas |
| $\rho$ | Renombre | La misma relación con otros nombres de atributos |
| $\times$ | Producto | Cada tupla de una con cada tupla de la otra |
| $\bowtie$ | Reunión natural | Las combinaciones que coinciden en los atributos del mismo nombre |
| $\bowtie_c$ | Reunión condicional | Las combinaciones que cumplen la condición $c$ |
| $\cup \quad \cap \quad -$ | Unión, intersección y diferencia | Las de los conjuntos, entre relaciones con los mismos atributos |
| $\div$ | División | Los valores que aparecen con **todas** las tuplas del divisor |

### La división paso a paso

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/es/division-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/es/division-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/es/division-dark.svg">
  <img src="img/es/division-light.svg" alt="La división relacional paso a paso, con los datos del ejercicio 3.6. Cinco proveedores venden algo; con dos partes rojas tendría que haber diez pares, y faltan cinco. A los proveedores 2, 4 y 5 les falta alguno. Quedan el 1 y el 3" width="100%">
</picture>

La división se define con los otros operadores. Si $R$ tiene los pares y $S$, lo que hay que cumplir:

```math
R \div S = \pi_{a}(R) - \pi_{a}\big((\pi_{a}(R) \times S) - R\big)
```

Se arman todos los pares que tendría que haber, se restan los que hay y quedan los que faltan. Quien aparece ahí no cumple, y los demás son el resultado.

Si el divisor está vacío, no falta ningún par y la división da todos los de $R$. En SQL eso cambia según cómo se escriba: contando no sale nadie, y con `NOT EXISTS` salen todos, también los que no venden nada.

## Ejercicio 1: componer operadores

> Explique la afirmación de que los operadores del álgebra relacional pueden componerse. ¿Por qué es importante la capacidad de componer operadores?

Cada operador recibe una o dos relaciones y devuelve otra relación. Entonces el resultado de uno sirve de entrada para el siguiente, igual que en $(2 + 3) \times 4$ la suma da un número que se puede multiplicar. El ejercicio 3.1 usa cuatro operadores, uno dentro del otro:

```math
\pi_{sname}\Big(\text{Proveedores} \bowtie \big(\text{Catalog} \bowtie \sigma_{color=\text{'roja'}}(\text{Parts})\big)\Big)
```

Es importante por dos motivos:

- **Alcanzan pocos operadores.** Cualquier consulta del álgebra se arma combinándolos, sin inventar uno nuevo para cada pregunta.
- **Se puede reordenar.** Como cada paso es una relación, una expresión se puede cambiar por otra equivalente. Así trabaja el optimizador de una base de datos: filtrar las partes rojas antes de la reunión da lo mismo que filtrarlas después, con menos tuplas en el medio.

## Ejercicio 2: tamaño del resultado

> $R_1$ tiene $N_1$ tuplas, $R_2$ tiene $N_2$, y $N_2 > N_1 > 0$. ¿Cuáles son el tamaño mínimo y el máximo de cada resultado?

| | Expresión | Mínimo | Máximo | Por qué |
|:---:|---|:---:|:---:|---|
| a | $R_1 \cup R_2$ | $N_2$ | $N_1 + N_2$ | El mínimo, si $R_1 \subseteq R_2$. El máximo, si no comparten ninguna tupla. |
| b | $R_1 \cap R_2$ | $0$ | $N_1$ | El mínimo, si no comparten ninguna tupla. El máximo, si $R_1 \subseteq R_2$. |
| c | $R_1 - R_2$ | $0$ | $N_1$ | El mínimo, si $R_1 \subseteq R_2$. El máximo, si no comparten ninguna tupla. |
| d | $R_1 \times R_2$ | $N_1 \cdot N_2$ | $N_1 \cdot N_2$ | Cada tupla de $R_1$ se combina con cada tupla de $R_2$. |
| e | $\sigma_{a=5}(R_1)$ | $0$ | $N_1$ | Puede no cumplirla ninguna tupla, o todas. |
| f | $\pi_{a}(R_1)$ | $1$ | $N_1$ | El mínimo, si todas tienen el mismo valor de $a$. El máximo, si son todos distintos. |
| g | $R_1 \div R_2$ | $0$ | $0$ | Un valor aparece si está con las $N_2$ tuplas de $R_2$. Para eso $R_1$ necesita al menos $N_2$ tuplas, y tiene menos. |

Para que tengan sentido, en a, b y c las dos relaciones tienen los mismos atributos. En d no comparten ningún nombre. En e y f, $a$ es un atributo de $R_1$. En g, los atributos de $R_2$ son una parte de los de $R_1$.

## Ejercicio 3: proveedores y partes

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-proveedores-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-proveedores-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-proveedores-dark.svg">
  <img src="img/er-proveedores-light.svg" alt="Proveedores y Parts se vinculan por Catalog, de muchos a muchos, con el atributo cost" width="100%">
</picture>

Es el esquema del ejercicio 1 de la [unidad 5](unidad-5-sql.md#1-proveedores-y-partes), con los mismos nombres y los mismos datos.

### 3.1 Proveedores con alguna parte roja

> Encuentre los snombres de Proveedores que provean alguna parte roja.

Se filtran las partes rojas. La reunión natural con `Catalog` se hace por `pid` y da quién las vende; la reunión con `Proveedores`, por `sid`, agrega el nombre.

```math
\begin{aligned}
A &\leftarrow \sigma_{color=\text{'roja'}}(\text{Parts}) \\
B &\leftarrow \text{Catalog} \bowtie A \\
C &\leftarrow \text{Proveedores} \bowtie B \\
&\pi_{sname}(C)
\end{aligned}
```

```text
 sname
 -----------------
 Big Red Tool
 Perfunctory Parts
 Yosemite Sham
 (3 filas)
```

En SQL: [1.1](unidad-5-sql.md#11-proveedores-con-alguna-parte-roja)

### 3.2 Proveedores con alguna parte roja o verde

> Encuentre los sids de Proveedores que provean alguna parte roja o verde.

Una sola selección con `∨`: la condición es sobre una misma parte.

```math
\begin{aligned}
A &\leftarrow \sigma_{color=\text{'roja'} \,\lor\, color=\text{'verde'}}(\text{Parts}) \\
B &\leftarrow \text{Catalog} \bowtie A \\
&\pi_{sid}(B)
\end{aligned}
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

En SQL: [1.2](unidad-5-sql.md#12-proveedores-con-alguna-parte-roja-o-verde)

### 3.3 Parte roja o dirección en Packer Street

> Encuentre los sids de Proveedores que provean alguna parte roja o vivan en "221 Packer Street".

Cada condición sale de una relación distinta. Las dos se proyectan a `sid`, y así se pueden unir.

```math
\begin{aligned}
A &\leftarrow \pi_{sid}\big(\text{Catalog} \bowtie \sigma_{color=\text{'roja'}}(\text{Parts})\big) \\
B &\leftarrow \pi_{sid}\big(\sigma_{address=\text{'221 Packer Street'}}(\text{Proveedores})\big) \\
&A \cup B
\end{aligned}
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

En SQL: [1.3](unidad-5-sql.md#13-parte-roja-o-dirección-en-packer-street)

### 3.4 Proveedores con una parte roja y una verde

> Encuentre los sids de Proveedores que provean alguna parte roja y alguna parte verde.

Se arma el conjunto de los que venden rojas y el de los que venden verdes, y se intersecan. La proyección va antes de la intersección: una fila roja completa nunca es igual a una verde.

```math
\begin{aligned}
A &\leftarrow \pi_{sid}\big(\text{Catalog} \bowtie \sigma_{color=\text{'roja'}}(\text{Parts})\big) \\
B &\leftarrow \pi_{sid}\big(\text{Catalog} \bowtie \sigma_{color=\text{'verde'}}(\text{Parts})\big) \\
&A \cap B
\end{aligned}
```

```text
 sid
 ---
 1
 4
 (2 filas)
```

En SQL: [1.4](unidad-5-sql.md#14-proveedores-con-una-parte-roja-y-una-verde)

### 3.5 Proveedores que venden todas las partes

> Encuentre los sids de Proveedores que provean cada parte.

«Todas» es una división. El dividendo tiene los pares (proveedor, parte) y el divisor, todas las partes. El precio se saca antes: si queda, la división pediría además el mismo precio.

```math
\begin{aligned}
A &\leftarrow \pi_{pid}(\text{Parts}) \\
B &\leftarrow \pi_{sid,\,pid}(\text{Catalog}) \\
&B \div A
\end{aligned}
```

```text
 sid
 ---
 1
 (1 fila)
```

En SQL: [1.5](unidad-5-sql.md#15-proveedores-que-venden-todas-las-partes)

### 3.6 Proveedores que venden todas las rojas

> Encuentre los sids de Proveedores que provean cada parte roja.

La misma división, y el divisor tiene solo las partes rojas.

```math
\begin{aligned}
A &\leftarrow \pi_{pid}\big(\sigma_{color=\text{'roja'}}(\text{Parts})\big) \\
B &\leftarrow \pi_{sid,\,pid}(\text{Catalog}) \\
&B \div A
\end{aligned}
```

```text
 sid
 ---
 1
 3
 (2 filas)
```

En SQL: [1.6](unidad-5-sql.md#16-proveedores-que-venden-todas-las-rojas)

### 3.7 Proveedores que venden todas las rojas y verdes

> Encuentre los sids de Proveedores que provean cada parte verde o roja.

El divisor es un solo conjunto con las rojas y las verdes, así que hay que vender todas.

```math
\begin{aligned}
A &\leftarrow \pi_{pid}\big(\sigma_{color=\text{'roja'} \,\lor\, color=\text{'verde'}}(\text{Parts})\big) \\
B &\leftarrow \pi_{sid,\,pid}(\text{Catalog}) \\
&B \div A
\end{aligned}
```

```text
 sid
 ---
 1
 (1 fila)
```

En SQL: [1.7](unidad-5-sql.md#17-proveedores-que-venden-todas-las-rojas-y-verdes)

### 3.8 Todas las rojas, o todas las verdes

> Encuentre los sids de Proveedores que provean cada parte roja o provean cada parte verde.

Son dos divisiones y después una unión: alcanza con completar uno de los dos colores.

```math
\begin{aligned}
R &\leftarrow \pi_{sid,\,pid}(\text{Catalog}) \\
A &\leftarrow R \div \pi_{pid}\big(\sigma_{color=\text{'roja'}}(\text{Parts})\big) \\
B &\leftarrow R \div \pi_{pid}\big(\sigma_{color=\text{'verde'}}(\text{Parts})\big) \\
&A \cup B
\end{aligned}
```

```text
 sid
 ---
 1
 3
 4
 (3 filas)
```

En SQL: [1.8](unidad-5-sql.md#18-todas-las-rojas-o-todas-las-verdes)

### 3.9 Pares donde el primero cobra más

> Encuentre los pares de sids tal que el proveedor con el primer sid cobre más por alguna parte que el proveedor con el segundo sid.

Hay que comparar dos filas de la misma relación, así que se usan dos copias con los atributos renombrados. La reunión pide la misma parte y un precio mayor en la primera.

```math
\begin{aligned}
C_1 &\leftarrow \rho_{(sid_1,\ pid_1,\ cost_1)}(\text{Catalog}) \\
C_2 &\leftarrow \rho_{(sid_2,\ pid_2,\ cost_2)}(\text{Catalog}) \\
A &\leftarrow C_1 \bowtie_{pid_1 = pid_2 \,\land\, cost_1 > cost_2} C_2 \\
&\pi_{sid_1,\,sid_2}(A)
\end{aligned}
```

```text
 sid1 | sid2
 -----+-----
 1    | 2
 1    | 3
 1    | 4
 1    | 5
 2    | 1
 2    | 4
 2    | 5
 3    | 1
 3    | 2
 3    | 4
 3    | 5
 4    | 1
 4    | 2
 4    | 3
 5    | 1
 5    | 2
 5    | 4
 (17 filas)
```

En SQL: [1.9](unidad-5-sql.md#19-pares-donde-el-primero-cobra-más)

### 3.10 Partes con al menos dos proveedores

> Encuentre los pids de partes provistas por al menos dos proveedores diferentes.

Las mismas dos copias. Si la misma parte aparece con dos proveedores distintos, la venden al menos dos.

```math
\begin{aligned}
C_1 &\leftarrow \rho_{(sid_1,\ pid_1,\ cost_1)}(\text{Catalog}) \\
C_2 &\leftarrow \rho_{(sid_2,\ pid_2,\ cost_2)}(\text{Catalog}) \\
A &\leftarrow C_1 \bowtie_{pid_1 = pid_2 \,\land\, sid_1 \neq sid_2} C_2 \\
&\pi_{pid_1}(A)
\end{aligned}
```

```text
 pid1
 ----
 1
 2
 3
 4
 5
 6
 8
 (7 filas)
```

En SQL: [1.10](unidad-5-sql.md#110-partes-con-al-menos-dos-proveedores)

### 3.11 Las partes más caras de Yosemite Sham

> Encuentre los pids de las partes más caras provistas por el proveedor llamado Yosemite Sham.

No hay un operador `MAX`, pero «la más cara» es «ninguna otra cuesta más». Se buscan las que cuestan menos que alguna otra, $M$, y se restan. La resta es entre pares (parte, precio), por si hay dos proveedores con ese nombre y precios distintos.

```math
\begin{aligned}
Y &\leftarrow \pi_{pid,\,cost}\big(\text{Catalog} \bowtie \sigma_{sname=\text{'Yosemite Sham'}}(\text{Proveedores})\big) \\
Y_1 &\leftarrow \rho_{(pid_1,\ cost_1)}(Y) \\
Y_2 &\leftarrow \rho_{(pid_2,\ cost_2)}(Y) \\
M &\leftarrow \pi_{pid_1,\,cost_1}\big(Y_1 \bowtie_{cost_1 < cost_2} Y_2\big) \\
&\pi_{pid}(Y - M)
\end{aligned}
```

```text
 pid
 ---
 2
 4
 (2 filas)
```

En SQL: [1.11](unidad-5-sql.md#111-las-partes-más-caras-de-yosemite-sham)

### 3.12 Partes que todos venden a menos de 200

> Encuentre los pids de partes provistas por cada proveedor a menos de $200. (Si algún proveedor no provee la parte o cobra $200 o más, la parte no se lista.)

Primero quedan las ventas de menos de 200. Después se divide por todos los proveedores: si uno no la vende, o la cobra 200 o más, le falta su par y la parte no aparece.

```math
\begin{aligned}
A &\leftarrow \pi_{pid,\,sid}\big(\sigma_{cost<200}(\text{Catalog})\big) \\
B &\leftarrow \pi_{sid}(\text{Proveedores}) \\
&A \div B
\end{aligned}
```

```text
 pid
 ---
 5
 (1 fila)
```

En SQL: [1.12](unidad-5-sql.md#112-partes-que-todos-venden-a-menos-de-200)

## Ejercicio 4: qué calcula cada expresión

> Considere el esquema del ejercicio anterior. Indique qué calculan las siguientes expresiones.

### 4.a

```math
\pi_{sname}\Big(\pi_{sid}\big(\sigma_{color=\text{'roja'}}(\text{Parts}) \bowtie \sigma_{cost<100}(\text{Catalog})\big) \bowtie \text{Proveedores}\Big)
```

Los nombres de los proveedores que venden alguna parte roja a menos de 100.

### 4.b

```math
\pi_{sname}\Big(\pi_{sid}\big(\sigma_{color=\text{'roja'}}(\text{Parts}) \bowtie \sigma_{cost<100}(\text{Catalog}) \bowtie \text{Proveedores}\big)\Big)
```

No se puede calcular. La proyección de adentro deja solo `sid`, así que la de afuera pide un atributo, `sname`, que ya no existe.

### 4.c

```math
\begin{aligned}
&\pi_{sname}\big(\sigma_{color=\text{'roja'}}(\text{Parts}) \bowtie \sigma_{cost<100}(\text{Catalog}) \bowtie \text{Proveedores}\big) \\
\cap\ &\pi_{sname}\big(\sigma_{color=\text{'verde'}}(\text{Parts}) \bowtie \sigma_{cost<100}(\text{Catalog}) \bowtie \text{Proveedores}\big)
\end{aligned}
```

Los nombres que venden una parte roja y una verde a menos de 100. La intersección es entre nombres: si dos proveedores se llaman igual, y uno vende la roja y el otro la verde, ese nombre aparece aunque ninguno venda las dos.

### 4.d

```math
\begin{aligned}
&\pi_{sid}\big(\sigma_{color=\text{'roja'}}(\text{Parts}) \bowtie \sigma_{cost<100}(\text{Catalog}) \bowtie \text{Proveedores}\big) \\
\cap\ &\pi_{sid}\big(\sigma_{color=\text{'verde'}}(\text{Parts}) \bowtie \sigma_{cost<100}(\text{Catalog}) \bowtie \text{Proveedores}\big)
\end{aligned}
```

Los `sid` de los proveedores que venden una parte roja y una verde a menos de 100. Como `sid` es la clave, no hay confusión posible entre dos proveedores.

### 4.e

```math
\begin{aligned}
\pi_{sname}\Big(\ &\pi_{sid,\,sname}\big(\sigma_{color=\text{'roja'}}(\text{Parts}) \bowtie \sigma_{cost<100}(\text{Catalog}) \bowtie \text{Proveedores}\big) \\
\cap\ &\pi_{sid,\,sname}\big(\sigma_{color=\text{'verde'}}(\text{Parts}) \bowtie \sigma_{cost<100}(\text{Catalog}) \bowtie \text{Proveedores}\big)\Big)
\end{aligned}
```

Los nombres de los proveedores del 4.d. Es lo que el 4.c parece decir: al llevar también el `sid`, la intersección compara proveedores, y el nombre se proyecta al final.

## Ejercicio 5: vuelos y pilotos

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/er-vuelos-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/er-vuelos-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/er-vuelos-dark.svg">
  <img src="img/er-vuelos-light.svg" alt="Empleados y Avión se vinculan por Certificados, de muchos a muchos. Vuelos está solo" width="100%">
</picture>

Es el esquema del ejercicio 2 de la [unidad 5](unidad-5-sql.md#2-vuelos-aviones-y-pilotos). En los datos el nombre del avión trae el modelo, como *Boeing 747-400*, así que $aname = \text{'Boeing'}$ se programó como «empieza con Boeing».

### 5.1 Pilotos certificados para un Boeing

> Encuentre los eids de pilotos certificados para algún avión Boeing.

Se filtran los Boeing y la reunión con `Certificados`, por `aid`, dice quién los puede volar.

```math
\begin{aligned}
A &\leftarrow \sigma_{aname=\text{'Boeing'}}(\text{Avión}) \\
B &\leftarrow A \bowtie \text{Certificados} \\
&\pi_{eid}(B)
\end{aligned}
```

```text
 eid
 ---
 1
 (1 fila)
```

En SQL: [2.a](unidad-5-sql.md#2a-pilotos-certificados-para-un-boeing)

### 5.2 Los nombres de esos pilotos

> Encuentre los nombres de pilotos certificados para algún avión Boeing.

Los mismos pasos y una reunión más, por `eid`, para llegar al nombre.

```math
\begin{aligned}
A &\leftarrow \sigma_{aname=\text{'Boeing'}}(\text{Avión}) \\
B &\leftarrow A \bowtie \text{Certificados} \\
&\pi_{ename}(B \bowtie \text{Empleados})
\end{aligned}
```

```text
 ename
 -----
 Ana
 (1 fila)
```

En SQL: [2.b](unidad-5-sql.md#2b-los-nombres-de-esos-pilotos)

### 5.3 Aviones para volar de Bonn a Madras sin escalas

> Encuentre los aids de todos los aviones que pueden ser usados para vuelos sin escala desde Bonn hasta Madras.

La selección da el vuelo y su distancia. `Avión` y `Vuelos` no comparten ningún atributo, así que la reunión lleva una condición: que la autonomía alcance.

```math
\begin{aligned}
A &\leftarrow \sigma_{from=\text{'Bonn'} \,\land\, to=\text{'Madras'}}(\text{Vuelos}) \\
B &\leftarrow \text{Avión} \bowtie_{cruisingrange \,\geq\, distance} A \\
&\pi_{aid}(B)
\end{aligned}
```

```text
 aid
 ---
 2
 3
 6
 (3 filas)
```

En SQL: [2.c](unidad-5-sql.md#2c-aviones-para-volar-de-bonn-a-madras-sin-escalas)

### 5.4 Vuelos que puede hacer cada piloto bien pago

> Identifique los vuelos que pueden ser piloteados por cada piloto cuyo salario sea mayor a $100,000.

Otra división. $A$ tiene los pilotos bien pagos; la intersección con `Certificados` saca a los empleados que ganan mucho y no son pilotos, porque con uno solo de ellos no quedaría ningún vuelo. $D$ tiene cada vuelo con los pilotos que lo pueden hacer.

```math
\begin{aligned}
A &\leftarrow \pi_{eid}\big(\sigma_{salary>100000}(\text{Empleados})\big) \cap \pi_{eid}(\text{Certificados}) \\
B &\leftarrow \text{Vuelos} \bowtie_{distance \,\leq\, cruisingrange} \text{Avión} \\
D &\leftarrow \pi_{flno,\,eid}(B \bowtie \text{Certificados}) \\
&D \div A
\end{aligned}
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

En SQL: [2.d](unidad-5-sql.md#2d-vuelos-que-puede-hacer-cada-piloto-bien-pago)

### 5.5 Más de 3.000 de autonomía y ningún Boeing

> Encuentre los nombres de pilotos que pueden operar aviones con un rango mayor a 3,000 millas pero que NO estén certificados para ningún avión Boeing.

$B$ son los pilotos con algún avión de más de 3.000 y $D$, los que tienen un Boeing. La resta se hace entre pilotos, y al final se busca el nombre.

```math
\begin{aligned}
B &\leftarrow \pi_{eid}\big(\text{Certificados} \bowtie \sigma_{cruisingrange>3000}(\text{Avión})\big) \\
D &\leftarrow \pi_{eid}\big(\text{Certificados} \bowtie \sigma_{aname=\text{'Boeing'}}(\text{Avión})\big) \\
&\pi_{ename}\big((B - D) \bowtie \text{Empleados}\big)
\end{aligned}
```

```text
 ename
 -----
 Bruno
 Carla
 (2 filas)
```

En SQL: [2.e](unidad-5-sql.md#2e-más-de-3000-de-autonomía-y-ningún-boeing)

### 5.6 Empleados con el mayor salario

> Encuentre los eids de empleados que ganan el mayor salario.

La idea del 3.11: a todos los empleados se les restan los que ganan menos que alguien.

```math
\begin{aligned}
E_1 &\leftarrow \rho_{(eid_1,\ sal_1)}(\pi_{eid,\,salary}(\text{Empleados})) \\
E_2 &\leftarrow \rho_{(eid_2,\ sal_2)}(\pi_{eid,\,salary}(\text{Empleados})) \\
M &\leftarrow \pi_{eid_1}\big(E_1 \bowtie_{sal_1 < sal_2} E_2\big) \\
&\pi_{eid}(\text{Empleados}) - M
\end{aligned}
```

```text
 eid
 ---
 1
 4
 (2 filas)
```

En SQL: [2.f](unidad-5-sql.md#2f-empleados-con-el-mayor-salario)

### 5.7 Empleados con el segundo mayor salario

> Encuentre los eids de empleados que ganan el segundo mayor salario.

Se sacan los del salario más alto, $T$, y se repiten los pasos del 5.6 sobre los que quedan, $B$.

```math
\begin{aligned}
T &\leftarrow \text{el resultado del 5.6} \\
B &\leftarrow \text{Empleados} - (\text{Empleados} \bowtie T) \\
B_1 &\leftarrow \rho_{(eid_1,\ sal_1)}(\pi_{eid,\,salary}(B)) \\
B_2 &\leftarrow \rho_{(eid_2,\ sal_2)}(\pi_{eid,\,salary}(B)) \\
&\pi_{eid}(B) - \pi_{eid_1}\big(B_1 \bowtie_{sal_1 < sal_2} B_2\big)
\end{aligned}
```

```text
 eid
 ---
 2
 5
 (2 filas)
```

En SQL: [2.g](unidad-5-sql.md#2g-empleados-con-el-segundo-mayor-salario)

### 5.8 Empleados con más certificaciones

> Encuentre los eids de empleados que están certificados para el mayor número de aviones.

**No se puede.** Habría que contar cuántas veces aparece cada piloto y comparar esos totales, y el álgebra relacional no cuenta. El truco del 5.9 no alcanza: ahí el número está fijo en la expresión, y acá depende de los datos.

En SQL: [2.h](unidad-5-sql.md#2h-empleados-con-más-certificaciones)

### 5.9 Empleados con exactamente tres

> Encuentre los eids de los empleados que están certificados para exactamente tres aviones.

Contar hasta un número fijo se puede. Tener *al menos tres* es aparecer en tres copias de `Certificados` con el mismo empleado y tres aviones distintos; el orden $aid_1 < aid_2 < aid_3$ evita las repeticiones. *Exactamente tres* es al menos tres menos al menos cuatro.

```math
\begin{aligned}
C_k &\leftarrow \rho_{(eid_k,\ aid_k)}(\text{Certificados}) \qquad k = 1, \dots, 4 \\
T &\leftarrow C_1 \bowtie_{eid_1 = eid_2 \,\land\, aid_1 < aid_2} C_2 \bowtie_{eid_2 = eid_3 \,\land\, aid_2 < aid_3} C_3 \\
F &\leftarrow T \bowtie_{eid_3 = eid_4 \,\land\, aid_3 < aid_4} C_4 \\
&\pi_{eid_1}(T) - \pi_{eid_1}(F)
\end{aligned}
```

```text
 eid1
 ----
 2
 (1 fila)
```

En SQL: [2.i](unidad-5-sql.md#2i-empleados-con-exactamente-tres)

### 5.10 Total pagado en salarios

> Encuentre la cantidad total de dinero pagado en concepto de salario.

**No se puede.** El álgebra relacional no tiene funciones de agregación: ningún operador suma los valores de una columna.

En SQL: [2.j](unidad-5-sql.md#2j-total-pagado-en-salarios)

### 5.11 Si hay una secuencia de vuelos entre dos ciudades

> ¿Hay alguna secuencia de vuelos de una ciudad a otra, con cualquier cantidad de escalas? Cada vuelo tiene que salir de la ciudad a la que llegó el anterior.

**No se puede** si no hay un límite de escalas. Cada reunión de `Vuelos` consigo misma agrega un vuelo al recorrido, y una expresión tiene una cantidad fija de reuniones: siempre puede haber un viaje con uno más. Con un máximo de escalas sí se puede, uniendo el resultado de cada cantidad.

SQL lo resuelve con una consulta recursiva, que repite la reunión hasta que no aparecen ciudades nuevas. Estas son las ciudades a las que se llega desde Corrientes; Madrid está, con tres vuelos:

```sql
WITH RECURSIVE Alcanzables(ciudad) AS (
    SELECT "to" FROM Vuelos WHERE "from" = 'Corrientes'
    UNION
    SELECT V."to"
    FROM Alcanzables A
    INNER JOIN Vuelos V ON V."from" = A.ciudad
)
SELECT ciudad FROM Alcanzables;
```

```text
 ciudad
 ------------
 Buenos Aires
 Madrid
 Resistencia
 (3 filas)
```

`UNION` descarta las ciudades repetidas, y por eso termina aunque haya vuelos de ida y vuelta, como los de Bonn y Madras.
