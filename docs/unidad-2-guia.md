# Unidad 2: guía de la cátedra

Los ocho ejercicios de la guía de modelo entidad-relación, resueltos. La [notación](unidad-2-modelo-entidad-relacion.md#cómo-se-leen-los-diagramas) es la misma que en los demás diagramas, y cada modelo tiene sus tablas en un archivo SQL.

- [1. Los términos del modelo](#1-los-términos-del-modelo)
- [2. Quién dicta qué](#2-quién-dicta-qué)
- [3. Proyectos de investigación](#3-proyectos-de-investigación)
- [4. Empleados, departamentos e hijos](#4-empleados-departamentos-e-hijos)
- [5. Una discográfica](#5-una-discográfica)
- [6. El aeropuerto](#6-el-aeropuerto)
- [7. Farmacias](#7-farmacias)
- [8. Una galería de arte](#8-una-galería-de-arte)

## 1. Los términos del modelo

> Explique brevemente los términos del modelo entidad-relación.

| Término | Qué es |
|---|---|
| **Atributo** | Un dato que describe a una entidad o a un vínculo, como el nombre de un empleado. |
| **Dominio** | El conjunto de valores que puede tomar un atributo. El de una edad son los enteros positivos. |
| **Entidad** | Una cosa del mundo real que se distingue de las demás: el empleado Luis. |
| **Vínculo** | Una asociación entre dos o más entidades: Luis trabaja en Ventas. |
| **Conjunto de entidades** | Las entidades del mismo tipo, con los mismos atributos: todos los empleados. Es el rectángulo del diagrama. |
| **Conjunto de vínculos** | Los vínculos del mismo tipo: quién trabaja en qué departamento. Es el rombo. |
| **Vínculo uno a muchos** | Un departamento tiene un gerente, y un empleado puede ser gerente de varios. En el diagrama lleva una flecha del lado del departamento. |
| **Vínculo muchos a muchos** | Un empleado trabaja en varios departamentos y en un departamento trabajan varios empleados. No lleva flechas. |
| **Restricción de participación** | Dice si todas las entidades tienen que estar en el vínculo. Si están todas es total, y va con línea gruesa; si no, es parcial. |
| **Restricción de solapado** | En una jerarquía, dice si una entidad puede ser de dos subclases a la vez: alguien contratado y de planta. |
| **Restricción de completud** | En una jerarquía, dice si toda entidad de arriba es de alguna de las de abajo, o si puede haber un empleado que no sea de ningún tipo. |
| **Conjunto de entidades débiles** | El que no tiene una clave propia. Se identifica con su clave parcial y la clave de otra entidad: un hijo, por su nombre y por el empleado que es su padre. |
| **Agregación** | Permite que un vínculo participe de otro vínculo, como si fuera una entidad. En el diagrama es un recuadro de puntos. |
| **Indicador de rol** | El nombre que lleva cada línea cuando una entidad se vincula consigo misma: supervisor y supervisado. |

## 2. Quién dicta qué

> Una universidad guarda profesores, identificados por su `dni`, y cursos, identificados por `idcurso`. Los profesores dictan cursos. Dibuje un diagrama para cada situación.

**2.1. El mismo curso en varios semestres, y se registran todos los dictados.** El semestre es una entidad y el vínculo, ternario. Como atributo no alcanza: un vínculo guarda cada par (profesor, curso) una sola vez.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g2-1-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g2-1-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g2-1-dark.svg">
  <img src="img/unidad-2/der-g2-1-light.svg" alt="Dicta es un vínculo ternario entre Profesor, Curso y Semestre" width="100%">
</picture>

**2.2 a 2.5. Se registra solo el dictado más reciente.** Alcanza con el semestre como atributo del vínculo, y lo que cambia son las restricciones.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g2-2-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g2-2-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g2-2-dark.svg">
  <img src="img/unidad-2/der-g2-2-light.svg" alt="Cuatro diagramas con Profesor, Dicta y Curso. En 2.2 no hay restricciones. En 2.3 hay una línea gruesa en Profesor. En 2.4, una línea gruesa con flecha en Profesor. En 2.5 se suma una línea gruesa en Curso" width="100%">
</picture>

| | Situación | En el diagrama |
|:---:|---|---|
| 2.2 | Un profesor puede dictar el mismo curso en varios semestres | Sin restricciones |
| 2.3 | Cada profesor dicta algún curso | Línea gruesa en Profesor |
| 2.4 | Cada profesor dicta exactamente uno | Línea gruesa y flecha en Profesor |
| 2.5 | Además, a cada curso lo dicta alguien | Se suma la línea gruesa en Curso |

**2.6. Un curso lo dicta un equipo, y puede que ningún integrante pueda darlo solo.** El que dicta es el equipo, así que pasa a ser una entidad. Los profesores lo integran.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g2-6-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g2-6-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g2-6-dark.svg">
  <img src="img/unidad-2/der-g2-6-light.svg" alt="Profesor integra Equipo, y Equipo dicta Curso. Todo Equipo tiene al menos un Profesor" width="100%">
</picture>

**En tablas:** [`guia-2-dictado.sql`](../sql/modelos/guia-2-dictado.sql)

- **Profesor**(<ins>dni</ins>)
- **Curso**(<ins>idcurso</ins>)
- **Semestre**(<ins>idsemestre</ins>)
- **Dicta_por_semestre**(<ins>dni, idcurso, idsemestre</ins>) · dni → Profesor, idcurso → Curso, idsemestre → Semestre
- **Dicta**(<ins>dni, idcurso</ins>, semestre) · dni → Profesor, idcurso → Curso
- **Profesor_con_curso**(<ins>dni</ins>, idcurso, semestre) · idcurso → Curso
- **Equipo**(<ins>idequipo</ins>)
- **Integra**(<ins>dni, idequipo</ins>) · dni → Profesor, idequipo → Equipo
- **Dicta_equipo**(<ins>idequipo, idcurso</ins>, semestre) · idequipo → Equipo, idcurso → Curso

En 2.4 y 2.5 `Dicta` no necesita una tabla: como cada profesor tiene un solo curso, es la columna `idcurso` de `Profesor_con_curso`.

## 3. Proyectos de investigación

> Modele profesores, proyectos, estudiantes de posgrado y departamentos. Cada proyecto lo administra un profesor y trabajan en él uno o más profesores y uno o más estudiantes. A cada estudiante lo supervisa un profesor en cada proyecto. Cada departamento lo dirige un profesor; los profesores reparten su tiempo entre departamentos, y cada estudiante tiene un departamento y otro estudiante, más antiguo, que lo asesora.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g3-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g3-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g3-dark.svg">
  <img src="img/unidad-2/der-g3-light.svg" alt="Administra e Investiga unen a Profesor con Proyecto. Asiste une a Proyecto con Estudiante, y está dentro de un recuadro que participa de Supervisa con Profesor. Dirige y Trabaja unen a Profesor con Departamento, Cursa une a Estudiante con Departamento y Asesora une a Estudiante consigo mismo" width="100%">
</picture>

- El recuadro de puntos es una **agregación**. El supervisor no es del estudiante ni del proyecto: es de cada estudiante **en** cada proyecto. Por eso `Supervisa` se vincula con `Asiste` entero, y la flecha dice que cada par tiene exactamente un supervisor.
- Con un vínculo ternario entre estudiante, proyecto y profesor no se podría decir «exactamente uno»: el mismo par podría aparecer con dos supervisores.
- `Trabaja` lleva `porcentaje`, que depende del profesor y del departamento.
- En `Asesora` la participación es parcial, porque el estudiante más antiguo no tiene a nadie que lo asesore.

**En tablas:** [`guia-3-investigacion.sql`](../sql/modelos/guia-3-investigacion.sql)

- **Profesor**(<ins>dni</ins>, nombre, edad, jerarquia, especialidad)
- **Departamento**(<ins>nro_depto</ins>, nombre, oficina, dni_director) · dni_director → Profesor
- **Trabaja**(<ins>dni, nro_depto</ins>, porcentaje) · dni → Profesor, nro_depto → Departamento
- **Proyecto**(<ins>nro_proyecto</ins>, sponsor, inicio, fin, presupuesto, dni_responsable) · dni_responsable → Profesor
- **Investiga**(<ins>dni, nro_proyecto</ins>) · dni → Profesor, nro_proyecto → Proyecto
- **Estudiante**(<ins>dni</ins>, nombre, edad, titulo, nro_depto, dni_asesor) · nro_depto → Departamento, dni_asesor → Estudiante
- **Asiste**(<ins>dni_estudiante, nro_proyecto</ins>, dni_supervisor) · dni_estudiante → Estudiante, nro_proyecto → Proyecto, dni_supervisor → Profesor

La agregación se resuelve sola en las tablas: el supervisor es una columna de `Asiste`. Quedan afuera del diagrama dos reglas: que los porcentajes de un profesor sumen 100 y que quien asesora sea más antiguo.

## 4. Empleados, departamentos e hijos

> De los empleados se guarda su `dni`, salario y teléfono; de los departamentos, número, nombre y presupuesto, y de los hijos, nombre y edad. Los empleados trabajan en departamentos, y a cada departamento lo administra un empleado. Un hijo se identifica por su nombre cuando se sabe quién es el padre, y sus datos no interesan si el padre deja la empresa.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g4-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g4-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g4-dark.svg">
  <img src="img/unidad-2/der-g4-light.svg" alt="Empleado y Departamento se vinculan por Trabaja y por Administra. Hijo es una entidad débil de Empleado, por Depende" width="100%">
</picture>

- Hijo es una **entidad débil**: dos empleados pueden tener un hijo con el mismo nombre. Se identifica con el nombre y el `dni` del empleado.
- Trabajar y administrar son dos vínculos distintos entre las mismas entidades. El segundo lleva una flecha: cada departamento tiene exactamente un administrador.

**En tablas:** [`guia-4-empresa.sql`](../sql/modelos/guia-4-empresa.sql)

- **Empleado**(<ins>dni</ins>, salario, telefono)
- **Departamento**(<ins>nro_dto</ins>, nombre_dto, presupuesto, dni_administrador) · dni_administrador → Empleado
- **Trabaja**(<ins>dni, nro_dto</ins>) · dni → Empleado, nro_dto → Departamento
- **Hijo**(<ins>dni_empleado, nombre</ins>, edad) · dni_empleado → Empleado

`Hijo` se borra con el empleado, por `ON DELETE CASCADE`. Es la última regla del enunciado.

## 5. Una discográfica

> De cada músico se guarda `dni`, nombre, domicilio y teléfono; varios comparten domicilio, y ningún domicilio tiene más de un teléfono. Hay instrumentos, con su nombre y clave musical; álbumes, con título, fecha de copyright y formato, y canciones, con título y autor. Un músico toca varios instrumentos e interpreta varias canciones. Una canción no puede estar en más de un álbum, y cada álbum tiene un músico que lo produce.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g5-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g5-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g5-dark.svg">
  <img src="img/unidad-2/der-g5-light.svg" alt="Musico se vincula con Domicilio por Vive, con Instrumento por Toca, con Cancion por Interpreta y con Album por Produce. Album contiene Cancion" width="100%">
</picture>

- El teléfono es del domicilio, no del músico. Así dos músicos que viven juntos comparten el número, y ningún domicilio puede tener dos.
- Cada álbum tiene exactamente un productor. Una canción está a lo sumo en un álbum, y su línea es fina porque puede no haber salido en ninguno.
- Toda canción tiene al menos un intérprete y todo álbum, al menos una canción.
- Se supuso que instrumentos y canciones tienen un número propio: dos canciones pueden llamarse igual.

**En tablas:** [`guia-5-discografica.sql`](../sql/modelos/guia-5-discografica.sql)

- **Domicilio**(<ins>direccion</ins>, telefono)
- **Musico**(<ins>dni</ins>, nombre, direccion) · direccion → Domicilio
- **Instrumento**(<ins>id_instrumento</ins>, nombre, clave_musical)
- **Album**(<ins>id_album</ins>, titulo, fecha_copyright, formato, dni_productor) · dni_productor → Musico
- **Cancion**(<ins>id_cancion</ins>, titulo, autor, id_album) · id_album → Album
- **Toca**(<ins>dni, id_instrumento</ins>) · dni → Musico, id_instrumento → Instrumento
- **Interpreta**(<ins>dni, id_cancion</ins>) · dni → Musico, id_cancion → Cancion

Una regla que el diagrama no puede expresar es que quien interpreta una canción toque algún instrumento: compara dos vínculos distintos.

## 6. El aeropuerto

> Cada avión tiene un número de registro y es de un modelo, con su capacidad y su peso. Los técnicos son expertos en uno o más modelos. Los controladores aéreos tienen un examen médico anual. Todos los empleados, identificados por `dni`, tienen un número de afiliación. Cada vez que un técnico le hace a un avión una prueba de la Administración Federal de Aviación (AFA) se guardan la fecha, las horas y el puntaje.

**6.1. El diagrama.**

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g6-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g6-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g6-dark.svg">
  <img src="img/unidad-2/der-g6-light.svg" alt="Avion es de un Modelo. Tecnico y Controlador son Empleado, y Tecnico es experto en Modelo. Realiza une Avion, Tecnico, Prueba y Control" width="100%">
</picture>

- `Control` es una entidad porque un técnico puede repetir la misma prueba en el mismo avión. Con un vínculo entre los tres solo quedaría una vez.
- **Solapado:** no. Un técnico no es controlador. **Completud:** no. Hay empleados que no son ninguna de las dos cosas.

**En tablas:** [`guia-6-aeropuerto.sql`](../sql/modelos/guia-6-aeropuerto.sql)

- **Modelo**(<ins>nro_modelo</ins>, capacidad, peso)
- **Avion**(<ins>nro_registro</ins>, nro_modelo) · nro_modelo → Modelo
- **Empleado**(<ins>dni</ins>, nro_afiliacion)
- **Tecnico**(<ins>dni</ins>, nombre, direccion, telefono, salario) · dni → Empleado
- **Controlador**(<ins>dni</ins>, fecha_examen) · dni → Empleado
- **Experto**(<ins>dni, nro_modelo</ins>) · dni → Tecnico, nro_modelo → Modelo
- **Prueba**(<ins>nro_afa</ins>, nombre, puntaje_max)
- **Control**(<ins>id_control</ins>, fecha, horas, puntaje, nro_afa, nro_registro, nro_modelo, dni_tecnico) · nro_afa → Prueba, (nro_registro, nro_modelo) → Avion, (dni_tecnico, nro_modelo) → Experto

**6.2. ¿Y si la prueba la tiene que hacer un experto en ese modelo?** El diagrama no lo puede expresar, porque relaciona dos vínculos: `Realiza` y `Experto`. En las tablas sí se puede. `Control` repite el modelo del avión, y con dos claves foráneas compuestas la base controla que ese modelo sea el del avión y que el técnico sea experto en él.

## 7. Farmacias

> Cada paciente tiene un médico de cabecera, y cada médico, al menos un paciente. Las farmacéuticas venden drogas, y el nombre comercial identifica a una droga dentro de su compañía; si la compañía se borra, sus drogas también. Las farmacias venden varias drogas, cada una a su precio. Los médicos recetan drogas a los pacientes, con fecha y cantidad, y solo interesa la última receta de cada una. Las farmacias firman contratos con las farmacéuticas, con inicio, fin, texto y un supervisor.

**7.1. El diagrama.**

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g7-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g7-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g7-dark.svg">
  <img src="img/unidad-2/der-g7-light.svg" alt="Cabecera une a Paciente con Medico. Prescribe es ternario entre Medico, Paciente y Droga. Droga es una entidad débil de Farmaceutica. Vende y Contrata unen a Farmacia con Droga y con Farmaceutica" width="100%">
</picture>

- Droga es una **entidad débil**: dos compañías pueden usar el mismo nombre comercial.
- `Prescribe` es ternario, y guarda cada combinación de médico, paciente y droga una sola vez. Es lo que se pide: solo la última.
- El precio es del vínculo `Vende`, porque cambia de una farmacia a otra.
- El supervisor es un atributo de `Contrata`. Puede cambiar, y siempre hay uno.

**En tablas:** [`guia-7-farmacias.sql`](../sql/modelos/guia-7-farmacias.sql)

- **Medico**(<ins>dni</ins>, nombre, especialidad, experiencia)
- **Paciente**(<ins>dni</ins>, nombre, direccion, edad, dni_medico) · dni_medico → Medico
- **Farmaceutica**(<ins>nombre</ins>, telefono)
- **Droga**(<ins>farmaceutica, nombre_comercial</ins>, formula) · farmaceutica → Farmaceutica
- **Farmacia**(<ins>nombre</ins>, direccion, telefono)
- **Vende**(<ins>farmacia, farmaceutica, droga</ins>, precio) · farmacia → Farmacia, (farmaceutica, droga) → Droga
- **Prescribe**(<ins>dni_medico, dni_paciente, farmaceutica, droga</ins>, fecha, cantidad) · dni_medico → Medico, dni_paciente → Paciente, (farmaceutica, droga) → Droga
- **Contrata**(<ins>farmacia, farmaceutica</ins>, inicio, fin, texto, supervisor) · farmacia → Farmacia, farmaceutica → Farmaceutica

**7.2. ¿Y si cada droga costara lo mismo en todas las farmacias?** El precio pasa a ser un atributo de Droga.

**7.3. ¿Y si hubiera que guardar todas las recetas?** La fecha tiene que ayudar a identificarlas. `Prescribe` pasa a ser una entidad, Receta, con un número propio y un vínculo con el médico, el paciente y la droga.

## 8. Una galería de arte

> De cada artista se guarda su nombre, que es único, lugar de nacimiento, edad y estilo. De cada obra, el artista, el año, un título único, el tipo y el precio. Las obras se clasifican en grupos, y una puede estar en varios. De cada cliente interesan su nombre, que es único, la dirección, cuánto gastó y qué artistas y grupos prefiere.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-g8-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-g8-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-g8-dark.svg">
  <img src="img/unidad-2/der-g8-light.svg" alt="Obra la crea un Artista y se clasifica en Grupo. Cliente prefiere artistas y prefiere grupos" width="100%">
</picture>

- Las preferencias son dos vínculos, porque a un cliente le puede gustar un artista sin que le interese ningún grupo.
- Cada obra es de exactamente un artista.
- «Trabajos de Picasso» es un grupo más. No reemplaza al vínculo entre la obra y su autor.

**En tablas:** [`guia-8-galeria.sql`](../sql/modelos/guia-8-galeria.sql)

- **Artista**(<ins>nombre</ins>, lugar_nacimiento, edad, estilo)
- **Obra**(<ins>titulo</ins>, anio, tipo, precio, artista) · artista → Artista
- **Grupo**(<ins>nombre</ins>)
- **Cliente**(<ins>nombre</ins>, direccion, total_gastado)
- **Clasifica**(<ins>titulo, grupo</ins>) · titulo → Obra, grupo → Grupo
- **Prefiere_artista**(<ins>cliente, artista</ins>) · cliente → Cliente, artista → Artista
- **Prefiere_grupo**(<ins>cliente, grupo</ins>) · cliente → Cliente, grupo → Grupo
