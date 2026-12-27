# Unidad 2: modelo entidad-relación

Ocho escenarios modelados. Cada uno tiene su diagrama, cómo se lee, y sus tablas en un archivo SQL que se puede correr.

La unidad sigue en otras dos páginas: [la guía de la cátedra](unidad-2-guia.md), con otros siete modelos, y [tres escenarios más](unidad-2-mas-escenarios.md), más grandes.

- [1. Universidad](#1-universidad)
- [2. Empresa](#2-empresa)
- [3. Ventas](#3-ventas)
- [4. Concesionaria](#4-concesionaria)
- [5. Hospital](#5-hospital)
- [6. Facultad](#6-facultad)
- [7. Facultad con evaluaciones](#7-facultad-con-evaluaciones)
- [10. Plataforma de streaming](#10-plataforma-de-streaming)

## Cómo se leen los diagramas

| En el dibujo | Qué es |
|---|---|
| Rectángulo azul | Una **entidad**. Con borde doble es una entidad débil, que no se identifica sola |
| Rombo rojo | Un **vínculo** entre entidades. Con borde doble es el que identifica a una entidad débil |
| Óvalo | Un **atributo**. Subrayado es la clave; con línea de puntos, la clave parcial de una entidad débil |
| Triángulo ES | Una **jerarquía**: las entidades de abajo son tipos de la de arriba y heredan sus atributos |
| Línea fina | Participación parcial: puede haber elementos sin ese vínculo |
| Línea gruesa | Participación **total**: todos los elementos tienen al menos uno |
| Flecha con un 1 | Cada elemento está **a lo sumo una vez** en el vínculo. Con línea gruesa, exactamente una |

En las tablas, la clave primaria va <ins>subrayada</ins> y después del punto van las claves foráneas, como *columna* → Tabla.

Una regla para todas: la participación total de un vínculo de muchos a muchos no entra en la definición de las tablas. Que un pedido tenga al menos un producto, por ejemplo, no se logra con claves ni con `NOT NULL`, y se controla con un disparador o en la aplicación.

## 1. Universidad

Un profesor dicta un curso en un aula. El dictado junta a los tres, así que es un vínculo **ternario**. Con tres vínculos de a dos se sabría qué cursos da cada profesor y qué aulas usa, pero no qué curso da en cada aula.

**a.** Las entidades y el vínculo.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-1a-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-1a-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-1a-dark.svg">
  <img src="img/unidad-2/der-1a-light.svg" alt="Profesor, Curso y Aula unidos por el vínculo ternario Dicta" width="100%">
</picture>

**b.** Con los atributos y las claves.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-1b-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-1b-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-1b-dark.svg">
  <img src="img/unidad-2/der-1b-light.svg" alt="El mismo vínculo, con los atributos de cada entidad. Las claves son id_prof, id_curso e id_aula" width="100%">
</picture>

**c.** Con una restricción de participación.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-1c-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-1c-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-1c-dark.svg">
  <img src="img/unidad-2/der-1c-light.svg" alt="El mismo vínculo, con una línea gruesa entre Aula y Dicta" width="100%">
</picture>

- En **c**, la línea gruesa dice que en toda aula se dicta al menos un curso. Profesor y Curso siguen con línea fina: puede haber un profesor sin cursos a cargo, o un curso que todavía no se dicta.

**En tablas:** [`carpeta-01-universidad.sql`](../sql/modelos/carpeta-01-universidad.sql)

- **Profesor**(<ins>id_prof</ins>, nombre, apellido, especialidad)
- **Curso**(<ins>id_curso</ins>, nombre)
- **Aula**(<ins>id_aula</ins>, capacidad)
- **Dicta**(<ins>id_prof, id_curso, id_aula</ins>) · id_prof → Profesor, id_curso → Curso, id_aula → Aula

La clave de `Dicta` son las tres: el mismo profesor puede dar el mismo curso en dos aulas.

## 2. Empresa

Los empleados atienden clientes y trabajan en proyectos, y algunos supervisan a otros.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-2-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-2-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-2-dark.svg">
  <img src="img/unidad-2/der-2-light.svg" alt="Empleado se vincula consigo mismo por Supervisa, con Cliente por Atiende y con Proyecto por Trabaja. Cada empleado tiene a lo sumo un supervisor" width="100%">
</picture>

- `Supervisa` une a Empleado consigo mismo, así que cada línea lleva su **rol**: supervisor o supervisado.
- La flecha con el 1 está del lado del supervisado: cada empleado tiene a lo sumo un supervisor. La línea es fina porque alguno no tiene, por ejemplo quien dirige la empresa.
- `Atiende` y `Trabaja` son de muchos a muchos.
- El `DNI` de un empleado tampoco se repite. Es una clave candidata; la que se eligió es `id_empleado`.

**En tablas:** [`carpeta-02-empresa.sql`](../sql/modelos/carpeta-02-empresa.sql)

- **Empleado**(<ins>id_empleado</ins>, DNI, nombre, apellido, telefono, id_supervisor) · id_supervisor → Empleado
- **Cliente**(<ins>DNI</ins>, nombre, apellido, telefono)
- **Proyecto**(<ins>id_proyecto</ins>, nombre, fecha_inicio)
- **Atiende**(<ins>id_empleado, dni_cliente</ins>) · id_empleado → Empleado, dni_cliente → Cliente
- **Trabaja**(<ins>id_empleado, id_proyecto</ins>) · id_empleado → Empleado, id_proyecto → Proyecto

`Supervisa` no necesita una tabla. Como hay un solo supervisor, es una columna de `Empleado`, que queda en `NULL` para quien no tiene.

## 3. Ventas

Los clientes realizan pedidos y cada pedido incluye productos, con su cantidad.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-3-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-3-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-3-dark.svg">
  <img src="img/unidad-2/der-3-light.svg" alt="Cada Pedido lo realiza exactamente un Cliente e incluye al menos un Producto. La cantidad es un atributo de Incluye" width="100%">
</picture>

- Pedido y `Realiza`: línea gruesa y flecha con un 1, o sea que cada pedido es de **exactamente un** cliente.
- Pedido e `Incluye`: línea gruesa, porque un pedido sin productos no tiene sentido.
- `cantidad` es un atributo del vínculo. No es del pedido, que tiene varios productos, ni del producto, que está en varios pedidos.

**En tablas:** [`carpeta-03-ventas.sql`](../sql/modelos/carpeta-03-ventas.sql)

- **Cliente**(<ins>DNI</ins>, nombre, apellido, telefono)
- **Pedido**(<ins>id_pedido</ins>, fecha, total, dni_cliente) · dni_cliente → Cliente
- **Producto**(<ins>id_producto</ins>, nombre, tipo, precio_u)
- **Incluye**(<ins>id_pedido, id_producto</ins>, cantidad) · id_pedido → Pedido, id_producto → Producto

`dni_cliente` va con `NOT NULL`: así ningún pedido queda sin cliente.

## 4. Concesionaria

Un cliente compra vehículos y puede pagar cada venta en varios pagos.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-4-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-4-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-4-dark.svg">
  <img src="img/unidad-2/der-4-light.svg" alt="Pago es una entidad débil de Venta, por Abona. Cada Venta pertenece a exactamente un Cliente e involucra al menos un Vehiculo, y cada Vehiculo está en exactamente una Venta" width="100%">
</picture>

- Pago es una **entidad débil**: `nro_pago` dice cuál es dentro de una venta (el pago 1, el 2), y se repite entre ventas distintas. Se identifica junto con su venta, por el vínculo `Abona`.
- Cada venta es de exactamente un cliente e involucra al menos un vehículo.
- Cada vehículo está en exactamente una venta: el modelo guarda los vehículos vendidos. Para guardar también los que están en exposición, la línea entre Vehiculo e `Involucra` tendría que ser fina.

**En tablas:** [`carpeta-04-concesionaria.sql`](../sql/modelos/carpeta-04-concesionaria.sql)

- **Cliente**(<ins>DNI</ins>, nombre, apellido, contacto)
- **Venta**(<ins>id_venta</ins>, fecha, total, dni_cliente) · dni_cliente → Cliente
- **Vehiculo**(<ins>id_auto</ins>, marca, modelo, id_venta) · id_venta → Venta
- **Pago**(<ins>id_venta, nro_pago</ins>, fecha, monto) · id_venta → Venta

La clave de `Pago` incluye la de su venta. La referencia va con `ON DELETE CASCADE`: si se borra la venta, se borran sus pagos.

## 5. Hospital

El personal de un hospital se divide en doctores, enfermeros y administrativos, y cada grupo se vincula de otra forma con los pacientes.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-5-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-5-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-5-dark.svg">
  <img src="img/unidad-2/der-5-light.svg" alt="Doctor, Enfermero y Administrativo son Personal. Doctor atiende a Paciente, Enfermero lo cuida y Administrativo lo registra. Cada Paciente tiene al menos un Doctor y exactamente un Administrativo que lo registró" width="100%">
</picture>

- El triángulo **ES** es una jerarquía. Un doctor es parte del personal: hereda `id_personal`, el nombre y lo demás, y suma su especialidad.
- Cada paciente es atendido por al menos un doctor y registrado por exactamente un administrativo. Puede no tener un enfermero asignado.
- `diagnostico` y `fecha_atencion` son de `Atiende`, porque dependen del doctor y del paciente a la vez.
- Un vínculo guarda cada par una sola vez, así que de un doctor y un paciente queda una atención. Para tener la historia completa, la atención tendría que ser una entidad.

**En tablas:** [`carpeta-05-hospital.sql`](../sql/modelos/carpeta-05-hospital.sql)

- **Personal**(<ins>id_personal</ins>, nombre, apellido, telefono, direccion)
- **Doctor**(<ins>id_personal</ins>, especialidad) · id_personal → Personal
- **Enfermero**(<ins>id_personal</ins>, sector, turno) · id_personal → Personal
- **Administrativo**(<ins>id_personal</ins>, puesto) · id_personal → Personal
- **Paciente**(<ins>DNI</ins>, nombre, apellido, obra_soc, id_administrativo) · id_administrativo → Administrativo
- **Atiende**(<ins>id_doctor, dni_paciente</ins>, diagnostico, fecha_atencion) · id_doctor → Doctor, dni_paciente → Paciente
- **Cuida**(<ins>id_enfermero, dni_paciente</ins>) · id_enfermero → Enfermero, dni_paciente → Paciente

La jerarquía son cuatro tablas con la misma clave. El diagrama no dice si alguien puede ser doctor y administrativo a la vez, ni si todo el personal es de alguno de los tres tipos: esas dos restricciones, de solapamiento y de completud, se escriben aparte.

## 6. Facultad

Los profesores dictan cursos, los cursos pertenecen a facultades y cada curso puede ser de grado o de posgrado.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-6-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-6-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-6-dark.svg">
  <img src="img/unidad-2/der-6-light.svg" alt="Cada Curso tiene al menos un Profesor y pertenece al menos a una Facultad. Grado y Posgrado son tipos de Curso" width="100%">
</picture>

- Las dos líneas gruesas salen de Curso: todo curso tiene al menos un profesor y es de al menos una facultad.
- No hay flechas, así que un curso puede tener varios profesores y compartirse entre facultades.
- Grado y Posgrado heredan los atributos de Curso. Un curso de grado suma el título al que corresponde y uno de posgrado, su tipo.
- La clave de Facultad es la dirección, porque el nombre se puede repetir entre universidades.

**En tablas:** [`carpeta-06-facultad.sql`](../sql/modelos/carpeta-06-facultad.sql)

- **Profesor**(<ins>id_profesor</ins>, nombre, apellido, especialidad)
- **Facultad**(<ins>direccion</ins>, nombre)
- **Curso**(<ins>id_curso</ins>, nombre, cupos, tot_horas)
- **Grado**(<ins>id_curso</ins>, titulo) · id_curso → Curso
- **Posgrado**(<ins>id_curso</ins>, tipo) · id_curso → Curso
- **Dicta**(<ins>id_profesor, id_curso</ins>) · id_profesor → Profesor, id_curso → Curso
- **Pertenece**(<ins>id_curso, direccion</ins>) · id_curso → Curso, direccion → Facultad

## 7. Facultad con evaluaciones

El modelo anterior, con estudiantes que rinden evaluaciones de los cursos.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-7-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-7-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-7-dark.svg">
  <img src="img/unidad-2/der-7-light.svg" alt="Al diagrama anterior se suma Rinde, un vínculo ternario entre Estudiante, Evaluacion y Curso. Cada Evaluacion la rinde exactamente un Estudiante, en un Curso" width="100%">
</picture>

- `Rinde` es ternario: quién rinde, qué evaluación y de qué curso.
- Cada evaluación está en exactamente un vínculo, o sea que es de un estudiante y de un curso. Un estudiante rinde al menos una y puede rendir muchas.
- `nota` es del vínculo y `nota_final`, de la evaluación.

**En tablas:** [`carpeta-07-evaluaciones.sql`](../sql/modelos/carpeta-07-evaluaciones.sql)

- **Profesor**(<ins>id_profesor</ins>, nombre, apellido, especialidad)
- **Facultad**(<ins>direccion</ins>, nombre)
- **Curso**(<ins>id_curso</ins>, nombre, cupos, tot_horas)
- **Grado**(<ins>id_curso</ins>, titulo) · id_curso → Curso
- **Posgrado**(<ins>id_curso</ins>, tipo) · id_curso → Curso
- **Dicta**(<ins>id_profesor, id_curso</ins>) · id_profesor → Profesor, id_curso → Curso
- **Pertenece**(<ins>id_curso, direccion</ins>) · id_curso → Curso, direccion → Facultad
- **Estudiante**(<ins>legajo</ins>, nombre, apellido, telefono)
- **Evaluacion**(<ins>id_evaluacion</ins>, nota_final, nota, legajo, id_curso) · legajo → Estudiante, id_curso → Curso

`Rinde` no necesita una propia: como cada evaluación aparece una sola vez, el estudiante, el curso y la nota entran en `Evaluacion`.

## 10. Plataforma de streaming

Los usuarios se suscriben a planes, registran dispositivos, arman listas y miran contenidos. Los contenidos son películas o series, y las series tienen episodios.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-10-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-10-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-10-dark.svg">
  <img src="img/unidad-2/der-10-light.svg" alt="Usuario tiene listas, se suscribe a planes, registra dispositivos, recomienda a otros usuarios y visualiza contenidos en un dispositivo. Contenido es Pelicula o Serie, y Episodio es una entidad débil de Serie. Profesional actúa en contenidos y los dirige" width="100%">
</picture>

- Hay dos **entidades débiles**. Una lista se identifica por su nombre dentro de un usuario, y un episodio, por su número dentro de una serie.
- `Visualiza` es ternario: qué usuario miró qué contenido y en qué dispositivo.
- `Recomienda` une a Usuario consigo mismo, con dos roles: quien recomienda y quien recibe la recomendación.
- Todo usuario está suscripto al menos a un plan, y `estado` dice si esa suscripción está activa o cancelada. Todo dispositivo lo registró al menos un usuario y todo contenido tiene al menos un director.
- `Actua` y `Dirige` son dos vínculos con el mismo Profesional, porque una persona puede hacer las dos cosas.

**En tablas:** [`carpeta-10-streaming.sql`](../sql/modelos/carpeta-10-streaming.sql)

- **Usuario**(<ins>id_usuario</ins>, nombre, apellido, telefono, correo)
- **Plan**(<ins>id_plan</ins>, tipo, precio, cant_dispositivos)
- **Dispositivo**(<ins>id_dispositivo</ins>, nombre, tipo)
- **Contenido**(<ins>id_contenido</ins>, titulo, clasificacion, fecha_estreno)
- **Pelicula**(<ins>id_contenido</ins>, duracion) · id_contenido → Contenido
- **Serie**(<ins>id_contenido</ins>, cant_temporadas) · id_contenido → Contenido
- **Episodio**(<ins>id_contenido, nro_episodio</ins>, titulo, duracion) · id_contenido → Serie
- **Profesional**(<ins>DNI</ins>, nombre, apellido)
- **Lista**(<ins>id_usuario, nombre</ins>) · id_usuario → Usuario
- **Se_suscribe**(<ins>id_usuario, id_plan</ins>, estado) · id_usuario → Usuario, id_plan → Plan
- **Registra**(<ins>id_usuario, id_dispositivo</ins>) · id_usuario → Usuario, id_dispositivo → Dispositivo
- **Recomienda**(<ins>id_recomienda, id_recomendado</ins>) · id_recomienda → Usuario, id_recomendado → Usuario
- **Visualiza**(<ins>id_usuario, id_contenido, id_dispositivo</ins>) · id_usuario → Usuario, id_contenido → Contenido, id_dispositivo → Dispositivo
- **Actua**(<ins>dni, id_contenido</ins>) · dni → Profesional, id_contenido → Contenido
- **Dirige**(<ins>dni, id_contenido</ins>) · dni → Profesional, id_contenido → Contenido

`Lista` y `Episodio` van con `ON DELETE CASCADE`, como toda entidad débil.
