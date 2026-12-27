# Unidad 4: álgebra relacional

Transcripción de la [carpeta manuscrita que entregó el grupo](../entrega-2026/Carpeta%20TP%20Unidad%204%20-%20%C3%81lgebra%20relacional.pdf). Los ejercicios son el 4.2 al 4.5 del capítulo 4 de *Sistemas de Gestión de Bases de Datos* (Ramakrishnan y Gehrke, 3.ª ed.), el libro de la cátedra.

Los ejercicios 3 y 5 también están programados en [`algebra/unidad4.py`](../algebra/unidad4.py). Los tests los evalúan sobre los mismos datos que las consultas SQL de la unidad 5 y comprueban que ambos den el mismo resultado.

**Nombres.** En la carpeta se usó `idp`, `idpa` y `precio`. Acá se usan `sid`, `pid` y `cost`, que son los nombres del esquema SQL, para que las dos unidades se puedan comparar. Por lo mismo, los valores son los de la guía de SQL: en la carpeta, la dirección del 3.3 es una de la Av. 9 de Julio, el proveedor del 3.11 es Juan García y el sueldo del 5.4 es 10.000.

Las marcas de los ejercicios significan:
- **corregido**: la entrega tenía un error y acá está la versión corregida.
- **agregado**: la entrega no lo resolvió.

---

## Ejercicio 2: tamaño del resultado

$R_1$ tiene $N_1$ tuplas, $R_2$ tiene $N_2$, y $N_2 > N_1 > 0$.

| Expresión | Mínimo | Máximo | Por qué |
|---|---|---|---|
| $R_1 \cup R_2$ | $N_2$ | $N_1 + N_2$ | Mínimo si $R_1 \subseteq R_2$; máximo si son disjuntas. |
| $R_1 \cap R_2$ | $0$ | $N_1$ | $0$ si son disjuntas; $N_1$ si $R_1 \subseteq R_2$. |
| $R_1 - R_2$ | $0$ | $N_1$ | $0$ si $R_1 \subseteq R_2$; $N_1$ si son disjuntas. |
| $R_1 \times R_2$ | $N_1 \cdot N_2$ | $N_1 \cdot N_2$ | Cada tupla de $R_1$ se combina con cada tupla de $R_2$. |
| $\sigma_{a=5}(R_1)$ | $0$ | $N_1$ | Ninguna tupla o todas cumplen la condición. |
| $\pi_{a}(R_1)$ | $1$ | $N_1$ | $1$ si todas tienen el mismo valor de $a$. |
| $R_1 / R_2$ | $0$ | $0$ | Un valor aparece en el resultado solo si está asociado con las $N_2$ tuplas de $R_2$. Para eso $R_1$ necesitaría al menos $N_2 > N_1$ tuplas. |

## Ejercicio 3: proveedores, partes y catálogo

Las consignas son las mismas que las de la unidad 5 ([`sql/proveedores`](../sql/proveedores/consultas)).

1. Nombres de proveedores con alguna parte roja.

   $$\pi_{sname}\big(Proveedores \bowtie (Catalog \bowtie \sigma_{color=\text{'roja'}}(Parts))\big)$$

2. Proveedores con alguna parte roja o verde.

   $$\pi_{sid}\big(Catalog \bowtie \sigma_{color=\text{'roja'} \lor color=\text{'verde'}}(Parts)\big)$$

3. Proveedores con alguna parte roja o que viven en la dirección pedida.

   $$\pi_{sid}\big(Catalog \bowtie \sigma_{color=\text{'roja'}}(Parts)\big) \cup \pi_{sid}\big(\sigma_{address=\text{'221 Packer Street'}}(Proveedores)\big)$$

4. Proveedores con alguna parte roja **y** alguna verde. **Corregido**: la entrega proyectaba después de intersecar, $\pi_{sid}(C \cap D)$. Así se comparan tuplas completas, y como una fila roja nunca es igual a una verde, el resultado queda siempre vacío. La proyección va antes:

   $$\pi_{sid}\big(Catalog \bowtie \sigma_{color=\text{'roja'}}(Parts)\big) \cap \pi_{sid}\big(Catalog \bowtie \sigma_{color=\text{'verde'}}(Parts)\big)$$

5. Proveedores que proveen **todas** las partes. Es una división.

   $$\pi_{sid,pid}(Catalog) \div \pi_{pid}(Parts)$$

6. Proveedores que proveen todas las partes rojas.

   $$\pi_{sid,pid}(Catalog) \div \pi_{pid}\big(\sigma_{color=\text{'roja'}}(Parts)\big)$$

7. Proveedores que proveen todas las partes que son rojas o verdes. **Agregado**: en la carpeta hay un ejercicio "7" que en realidad resuelve el 8.

   $$\pi_{sid,pid}(Catalog) \div \pi_{pid}\big(\sigma_{color=\text{'roja'} \lor color=\text{'verde'}}(Parts)\big)$$

8. Proveedores que proveen todas las rojas **o** todas las verdes. Son dos divisiones separadas.

   $$\big(\pi_{sid,pid}(Catalog) \div \pi_{pid}(\sigma_{color=\text{'roja'}}(Parts))\big) \cup \big(\pi_{sid,pid}(Catalog) \div \pi_{pid}(\sigma_{color=\text{'verde'}}(Parts))\big)$$

9. Pares de proveedores donde el primero cobra más que el segundo por alguna parte. Se renombra el catálogo para cruzarlo consigo mismo.

   $$C_1 \leftarrow \rho_{(sid_1,\ pid_1,\ cost_1)}(Catalog) \qquad C_2 \leftarrow \rho_{(sid_2,\ pid_2,\ cost_2)}(Catalog)$$

   $$\pi_{sid_1, sid_2}\big(C_1 \bowtie_{pid_1 = pid_2 \ \land\ cost_1 > cost_2} C_2\big)$$

10. Partes provistas por al menos dos proveedores distintos.

    $$\pi_{pid_1}\big(C_1 \bowtie_{pid_1 = pid_2 \ \land\ sid_1 \neq sid_2} C_2\big)$$

11. Partes más caras de Yosemite Sham. **Corregido**: la entrega devolvía *todas* las partes de ese proveedor. El álgebra relacional no tiene `MAX`, pero "la más cara" equivale a "ninguna otra cuesta más". La resta se hace entre pares $(pid, cost)$: si hay dos proveedores con ese nombre, una misma parte puede tener dos precios.

    $$Y \leftarrow \pi_{pid,cost}\big(Catalog \bowtie \sigma_{sname=\text{'Yosemite Sham'}}(Proveedores)\big)$$

    $$\pi_{pid}\Big(Y - \pi_{pid_1,cost_1}\big(\rho_{(pid_1,\ cost_1)}(Y) \bowtie_{cost_1 < cost_2} \rho_{(pid_2,\ cost_2)}(Y)\big)\Big)$$

12. Partes que todos los proveedores venden a menos de 200.

    $$\pi_{pid,sid}\big(\sigma_{cost<200}(Catalog)\big) \div \pi_{sid}(Proveedores)$$

## Ejercicio 4: qué calcula cada consulta

Las cinco consultas del libro filtran partes rojas (y verdes) y precios menores a 100:

- **a.** Los nombres de los proveedores que venden alguna parte roja a menos de 100.
- **b.** Da error: después de $\pi_{sid}$ ya no existe el atributo $sname$ que se quiere proyectar.
- **c.** Los nombres de los proveedores que venden una parte roja y una verde a menos de 100. Como la intersección se hace sobre los nombres, dos proveedores distintos con el mismo nombre podrían aparecer juntos por error.
- **d.** Los `sid` de los proveedores que venden una parte roja y una verde a menos de 100.
- **e.** Lo mismo que c, pero sin el problema de los nombres repetidos: se interseca sobre $(sid, sname)$ y recién después se proyecta el nombre.

## Ejercicio 5: vuelos y pilotos

Las consignas son las mismas que las de la unidad 5 ([`sql/vuelos`](../sql/vuelos/consultas)).

1. Pilotos certificados para algún Boeing.

   $$\pi_{eid}\big(\sigma_{aname=\text{'Boeing'}}(Avi\acute{o}n) \bowtie Certificados\big)$$

2. Sus nombres.

   $$\pi_{ename}\big(\sigma_{aname=\text{'Boeing'}}(Avi\acute{o}n) \bowtie Certificados \bowtie Empleados\big)$$

3. Aviones que pueden volar sin escalas de Bonn a Madras.

   $$A \leftarrow \sigma_{from=\text{'Bonn'} \ \land\ to=\text{'Madras'}}(Vuelos)$$

   $$\pi_{aid}\big(Avi\acute{o}n \bowtie_{cruisingrange \geq distance} A\big)$$

4. Vuelos que puede pilotear **cada** piloto que gana más de 100.000. **Corregido**: la entrega dividía por todos los empleados que ganan más de 100.000, sin importar si son pilotos. Basta un empleado bien pago que no sea piloto (en los datos de prueba, Diego) para que el resultado quede vacío. El divisor tienen que ser solo los pilotos.

   $$A \leftarrow \pi_{eid}\big(\sigma_{salary>100000}(Empleados)\big) \cap \pi_{eid}(Certificados)$$

   $$B \leftarrow Vuelos \bowtie_{distance \leq cruisingrange} Avi\acute{o}n$$

   $$\pi_{flno,eid}(B \bowtie Certificados) \div A$$

5. Pilotos que vuelan aviones de más de 3000 de autonomía pero no están certificados para ningún Boeing.

   $$B \leftarrow \pi_{eid}\big(Certificados \bowtie \sigma_{cruisingrange>3000}(Avi\acute{o}n)\big) \qquad D \leftarrow \pi_{eid}\big(Certificados \bowtie \sigma_{aname=\text{'Boeing'}}(Avi\acute{o}n)\big)$$

   $$\pi_{ename}\big((B - D) \bowtie Empleados\big)$$

6. Empleados con el sueldo más alto: todos menos los que ganan menos que alguien.

   $$E_1 \leftarrow \rho_{(eid_1,\ ename_1,\ sal_1)}(Empleados) \qquad E_2 \leftarrow \rho_{(eid_2,\ ename_2,\ sal_2)}(Empleados)$$

   $$Max \leftarrow \pi_{eid}(Empleados) - \pi_{eid_1}\big(E_1 \bowtie_{sal_1 < sal_2} E_2\big)$$

7. Segundo sueldo más alto: se sacan los del máximo y se repite el ejercicio 6 sobre el resto.

   $$B \leftarrow Empleados - (Empleados \bowtie Max)$$

   $$\pi_{eid}(B) - \pi_{eid_1}\big(\rho_{(eid_1,\ ename_1,\ sal_1)}(B) \bowtie_{sal_1 < sal_2} \rho_{(eid_2,\ ename_2,\ sal_2)}(B)\big)$$

8. Certificados para la mayor cantidad de aviones: **no se puede** en álgebra relacional, porque habría que contar cuántas veces aparece cada piloto y comparar esos totales.
9. Certificados para exactamente tres aviones. **Agregado**: la carpeta dice que no se puede, pero contar hasta un número **fijo** sí se puede. "Al menos tres" son tres copias de $Certificados$ con el mismo `eid` y `aid` distintos (en orden creciente, para no repetir combinaciones). "Exactamente tres" es "al menos tres" menos "al menos cuatro":

   $$C_k \leftarrow \rho_{(eid_k,\ aid_k)}(Certificados)$$

   $$AlMenos_3 \leftarrow \pi_{eid_1}\big(C_1 \bowtie_{eid_1 = eid_2 \ \land\ aid_1 < aid_2} C_2 \bowtie_{eid_2 = eid_3 \ \land\ aid_2 < aid_3} C_3\big)$$

   $$AlMenos_3 - AlMenos_4$$

   Lo que no se puede es comparar contra una cantidad que depende de los datos, como en el 8.
10. Total pagado en sueldos: **no se puede**, porque el álgebra relacional no tiene funciones de agregación.

El libro tiene un punto 11, que la carpeta no incluye: si existe una secuencia de vuelos entre dos ciudades con cualquier cantidad de escalas. Tampoco se puede, porque haría falta una clausura transitiva y cada expresión del álgebra hace una cantidad fija de joins. En SQL se resuelve con `WITH RECURSIVE`.
