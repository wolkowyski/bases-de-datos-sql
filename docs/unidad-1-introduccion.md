# Unidad 1: introducción a las bases de datos

Las nueve preguntas de la guía, respondidas.

- [1. Por qué una base de datos y no archivos](#1-por-qué-una-base-de-datos-y-no-archivos)
- [2. Independencia lógica](#2-independencia-lógica)
- [3. Independencia física y lógica](#3-independencia-física-y-lógica)
- [4. Los tres niveles](#4-los-tres-niveles)
- [5. El administrador de la base](#5-el-administrador-de-la-base)
- [6. Qué características pagar](#6-qué-características-pagar)
- [7. Qué representa la información](#7-qué-representa-la-información)
- [8. La estructura de un SGBD](#8-la-estructura-de-un-sgbd)
- [9. Transacciones](#9-transacciones)

## 1. Por qué una base de datos y no archivos

> ¿Por qué elegiría un sistema de base de datos en lugar de almacenar los datos simplemente en archivos del sistema?

Porque con archivos cada programa tiene que resolver por su cuenta lo que un SGBD (sistema de gestión de bases de datos) ya trae resuelto:

- **Independencia de datos.** Los programas no dependen de cómo están guardados los datos.
- **Acceso eficiente.** Índices y un optimizador, en lugar de recorrer archivos enteros.
- **Integridad y seguridad.** Las reglas y los permisos se declaran una vez y valen para todos los programas.
- **Concurrencia y recuperación.** Varias personas trabajan a la vez, y si el sistema se cae los datos quedan consistentes.
- **Menos desarrollo.** Una pregunta nueva es una consulta, no un programa.

Para pocos datos, un solo usuario y un formato que no cambia, un archivo puede alcanzar.

## 2. Independencia lógica

> ¿Qué es independencia de datos lógica y por qué es importante?

Es poder cambiar la estructura lógica de los datos, o sea las tablas, sin tocar los programas que los usan.

Si la tabla `Empleado` se parte en dos, `EmpleadoPublico` y `EmpleadoPrivado`, alcanza con definir una vista llamada `Empleado` que las una. Las consultas que ya existían siguen andando.

Es importante porque los programas suelen durar más que el diseño: sin ella, cada cambio en las tablas obliga a revisarlos todos.

## 3. Independencia física y lógica

> Explique la diferencia entre independencia de datos física y lógica.

| | Qué puede cambiar | Qué no se entera | Ejemplo |
|---|---|---|---|
| **Física** | Cómo se guardan los datos: archivos, orden, índices | Las tablas, y por lo tanto las consultas | Crear un índice: la consulta es la misma y tarda menos |
| **Lógica** | Las tablas | Las vistas y los programas que las usan | Partir una tabla en dos y definir una vista con el nombre viejo |

La física se logra casi siempre. La lógica tiene un límite: si se borra un dato que una vista mostraba, no hay forma de esconder el cambio.

## 4. Los tres niveles

> Explique la diferencia entre esquemas externo, interno y conceptual. ¿Cómo se relacionan estas capas con la independencia de datos?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/teoria/niveles-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/teoria/niveles-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/teoria/niveles-dark.svg">
  <img src="img/teoria/niveles-light.svg" alt="Tres niveles. Arriba, las vistas de cada grupo de usuarios. En el medio, el esquema conceptual. Abajo, el esquema interno. Entre las vistas y las tablas está la independencia lógica; entre las tablas y los archivos, la física" width="100%">
</picture>

- **Externo.** Lo que ve cada grupo de usuarios. Son vistas, y puede haber muchas.
- **Conceptual.** Todos los datos de la organización: las tablas, sus claves y sus restricciones. Hay uno solo.
- **Interno.** Cómo se guarda eso en el disco: archivos, orden de los registros e índices. También es uno.

Cada nivel se define sobre el de abajo, y esa correspondencia es la que absorbe los cambios. La que está entre el externo y el conceptual da la independencia **lógica**. La que está entre el conceptual y el interno, la **física**.

## 5. El administrador de la base

> ¿Cuáles son las responsabilidades de un DBA? Si nunca va a ejecutar sus propias consultas, ¿necesita entender de optimización?

- **Diseñar** el esquema conceptual y el físico: qué tablas hay, cómo se guardan y qué índices tienen.
- **Dar permisos.** Quién puede ver y cambiar cada cosa.
- **Cuidar la disponibilidad.** Copias de seguridad y recuperación después de una falla.
- **Ajustar** la base a medida que cambia el uso.

Sí, necesita entender de optimización. Los índices que crea sirven solo si el optimizador los usa, y las consultas que tienen que andar rápido son las de los demás. Sin saber cómo se ejecutan, no puede decidir el diseño físico ni explicar por qué algo tarda.

## 6. Qué características pagar

> Una empresa quiere guardar los datos de sus empleados en una PC sin red, sin compartirlos con nadie, y comprar un SGBD con la menor cantidad de características. ¿Por cuáles conviene pagar?

| Característica | ¿Se paga? | Por qué |
|---|:---:|---|
| Seguridad | Sí | Son datos personales. Que no se quieran compartir es la razón para protegerlos de quien se siente en esa PC |
| Control de concurrencia | No | Hay una sola máquina y un solo usuario por vez |
| Recuperación de fallos | Sí | Se puede cortar la luz en medio de un cambio, y no hay otra copia en la red |
| Mecanismo de vistas | No | Sirve para mostrarle a cada grupo una parte distinta, y acá hay un solo grupo |
| Lenguaje de consultas | Sí | El volumen es grande. Sin él, cada pregunta sería un programa |

## 7. Qué representa la información

> ¿Cuáles de estos ítems juegan un papel importante en la representación de información en una base de datos?

| Ítem | ¿Representa? | Por qué |
|---|:---:|---|
| Lenguaje de definición de datos | Sí | Con él se describen los esquemas: las tablas, sus columnas y sus restricciones |
| Lenguaje de manipulación de datos | No | Consulta y cambia los datos, pero no dice cómo se representan |
| Administrador de buffer | No | Mueve páginas entre el disco y la memoria, sin importar qué contienen |
| Modelo de datos | Sí | Da los conceptos para describirlos. En el relacional, todo es una tabla |

## 8. La estructura de un SGBD

> Describa la estructura de un DBMS. Si el sistema operativo suma funciones nuevas para los archivos, ¿qué capas habría que reescribir para aprovecharlas?

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/teoria/capas-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/teoria/capas-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/teoria/capas-dark.svg">
  <img src="img/teoria/capas-light.svg" alt="Las capas de un SGBD, de arriba hacia abajo: evaluación de consultas, archivos y métodos de acceso, gestor del buffer, gestor del espacio en disco y la base de datos. A los costados, el gestor de transacciones y bloqueos y el de recuperación" width="100%">
</picture>

Una consulta baja por las capas. La primera la analiza, elige un plan y lo ejecuta. El plan pide registros a los métodos de acceso, que saben en qué página está cada uno. El gestor del buffer trae la página a memoria si no estaba, y el del espacio en disco la lee. Las transacciones y la recuperación trabajan con las capas del medio, porque les importa cada lectura y cada escritura.

Habría que reescribir el **gestor del espacio en disco**, que es la única capa que habla con el sistema operativo. Las de arriba piden páginas y no saben de dónde salen. Si las funciones nuevas fueran de memoria o de lectura anticipada, también podría cambiar el gestor del buffer.

## 9. Transacciones

> Responda las siguientes preguntas sobre transacciones.

**9.1. ¿Qué es una transacción?** Una ejecución de un programa que lee y escribe en la base, y que se hace entera o no se hace. Pasar plata de una cuenta a otra son dos escrituras y una sola transacción.

**9.2. ¿Por qué un DBMS intercala las acciones de varias?** Porque leer el disco es lento. Mientras una espera una página, el procesador puede avanzar con otra. Además, una corta no tiene que esperar a que termine una larga. El resultado tiene que ser el mismo que si se hubieran hecho una detrás de otra, en algún orden.

**9.3. ¿Qué debe garantizar el usuario?** Que su transacción, corrida sola y completa sobre una base consistente, la deje consistente. Si resta 100 de una cuenta y suma 90 en la otra, el SGBD no tiene cómo saberlo. Del resto se ocupa el sistema: que se haga entera, que las demás no la molesten y que lo confirmado no se pierda.

**9.4. ¿Qué es el protocolo de bloqueo en dos fases?** Una regla para que el resultado sea el de algún orden en serie. Antes de leer un dato se pide un bloqueo compartido, y antes de escribirlo, uno exclusivo. Una transacción pasa por dos fases: primero pide bloqueos, y desde que suelta uno ya no puede pedir otros. En la versión **estricta** los suelta todos al final, así nadie lee un cambio que después se deshace. Dos transacciones que se esperan entre sí quedan en un interbloqueo; el sistema lo detecta y cancela una.

**9.5. ¿Qué es la propiedad WAL?** *Write-ahead logging*, o escribir antes en la bitácora. Todo cambio se anota en la bitácora, en disco, antes de que la página modificada llegue al disco. Es importante para recuperarse de una falla: con la bitácora se deshace lo que quedó a medias y se rehace lo confirmado que no había llegado a guardarse.
