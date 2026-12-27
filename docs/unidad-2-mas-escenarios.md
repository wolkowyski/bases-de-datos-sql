# Unidad 2: tres escenarios más

Tres modelos más grandes, de los ejercicios complementarios de la materia. Cada uno termina con lo que el diagrama no puede expresar y cómo se resuelve en las tablas.

- [Una librería por internet](#una-librería-por-internet)
- [Una administradora de consorcios](#una-administradora-de-consorcios)
- [Organizaciones no gubernamentales](#organizaciones-no-gubernamentales)

## Una librería por internet

> Una facultad vende apuntes por internet. Cada apunte es de una asignatura y su título no se repite dentro de ella; tiene fecha, costo, autores y temas. Los temas son de un área, y pueden depender de un tema principal. Los clientes se registran con su email y sus tarjetas de crédito. Cada compra genera una dirección, válida por un tiempo, y se paga con una tarjeta. Un autor también puede ser cliente.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-c1-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-c1-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-c1-dark.svg">
  <img src="img/unidad-2/der-c1-light.svg" alt="Apunte es una entidad débil de Asignatura y Tema, de Area. Tema se subordina a otro Tema. Autor y Cliente son Persona. Compra une a un Cliente con un Apunte y se paga con una Tarjeta" width="100%">
</picture>

- Apunte y Tema son **entidades débiles**. «Bridge» puede ser un tema de computación y otro de ingeniería civil.
- Autor y Cliente son Persona, con **solapado**: alguien puede ser las dos cosas, y su email se guarda una vez.
- `Compra` es una entidad porque el mismo cliente puede comprar el mismo apunte varias veces. La dirección la identifica.
- Cada tema tiene a lo sumo un tema principal.

**En tablas:** [`extra-libreria.sql`](../sql/modelos/extra-libreria.sql)

- **Area**(<ins>nombre</ins>)
- **Tema**(<ins>area, nombre</ins>, area_principal, nombre_principal) · area → Area, (area_principal, nombre_principal) → Tema
- **Asignatura**(<ins>codigo</ins>, nombre)
- **Apunte**(<ins>cod_asignatura, titulo</ins>, fecha_edicion, costo) · cod_asignatura → Asignatura
- **Persona**(<ins>email</ins>, nombre)
- **Autor**(<ins>email</ins>, instituto, curriculum) · email → Persona
- **Cliente**(<ins>email</ins>, direccion, cedula, telefono) · email → Persona
- **Tarjeta**(<ins>marca, numero</ins>, vencimiento, email) · email → Cliente
- **Trata**(<ins>cod_asignatura, area, tema</ins>) · cod_asignatura → Asignatura, (area, tema) → Tema
- **Aborda**(<ins>cod_asignatura, titulo, area, tema</ins>) · (cod_asignatura, titulo) → Apunte, (area, tema) → Tema
- **Escribe**(<ins>email, cod_asignatura, titulo</ins>) · email → Autor, (cod_asignatura, titulo) → Apunte
- **Compra**(<ins>url</ins>, inicio, fin, email, cod_asignatura, titulo, marca, numero) · email → Cliente, (cod_asignatura, titulo) → Apunte, (marca, numero, email) → Tarjeta

La compra guarda el email del cliente y la tarjeta, y su clave foránea lleva las tres columnas: la base no acepta que alguien pague con la tarjeta de otro. Queda afuera que al menos un tema del apunte sea también de su asignatura.

## Una administradora de consorcios

> Un estudio de abogados administra consorcios. Cada uno tiene un administrador, con honorarios anuales; propiedades, que son viviendas, locales u oficinas; un presidente y vocales, elegidos entre los propietarios, y una cuenta en un banco. Los propietarios pagan cuotas y pueden tener inquilinos. Las empresas contratadas, agrupadas por sector, cobran sus recibos de la cuenta del consorcio.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-c2-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-c2-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-c2-dark.svg">
  <img src="img/unidad-2/der-c2-light.svg" alt="Consorcio se vincula con Administrador, Cuenta, Empresa, Propietario, Gasto y Propiedad. Propiedad es una entidad débil de Consorcio y se divide en Vivienda, Local comercial y Oficina" width="100%">
</picture>

- Hay tres **entidades débiles**: una propiedad se identifica por portal, planta y letra dentro de su consorcio; una cuenta, por su número dentro del banco, y un gasto, por el número de recibo de cada empresa.
- Presidir y ser vocal son dos vínculos con Propietario. El primero lleva flecha, porque hay un solo presidente.
- La jerarquía de Propiedad es completa y sin solapado: cada propiedad es de un solo tipo.
- Una propiedad tiene a lo sumo un inquilino, y puede no tener.
- Se supuso que propietarios e inquilinos se identifican por su `dni`, y que cada consorcio tiene una cuenta para él solo.

**En tablas:** [`extra-consorcios.sql`](../sql/modelos/extra-consorcios.sql)

- **Administrador**(<ins>dni</ins>, nombre, nro_colegiado)
- **Banco**(<ins>codigo</ins>, nombre, contacto)
- **Cuenta**(<ins>cod_banco, sucursal, control, nro_cuenta</ins>, saldo) · cod_banco → Banco
- **Propietario**(<ins>dni</ins>, nombre, apellido, direccion, telefono)
- **Inquilino**(<ins>dni</ins>, nombre, apellido, telefono)
- **Consorcio**(<ins>codigo</ins>, nombre, calle, codigo_postal, localidad, dni_administrador, honorarios, dni_presidente, cod_banco, sucursal, control, nro_cuenta) · dni_administrador → Administrador, dni_presidente → Propietario, (cod_banco, sucursal, control, nro_cuenta) → Cuenta
- **Vocal**(<ins>cod_consorcio, dni</ins>) · cod_consorcio → Consorcio, dni → Propietario
- **Propiedad**(<ins>cod_consorcio, portal, planta, letra</ins>, porcentaje, dni_propietario, dni_inquilino, cod_banco, sucursal, control, nro_cuenta) · cod_consorcio → Consorcio, dni_propietario → Propietario, dni_inquilino → Inquilino, (cod_banco, sucursal, control, nro_cuenta) → Cuenta
- **Vivienda**(<ins>cod_consorcio, portal, planta, letra</ins>, habitaciones) · (cod_consorcio, portal, planta, letra) → Propiedad
- **Local_comercial**(<ins>cod_consorcio, portal, planta, letra</ins>, comercio, horario) · (cod_consorcio, portal, planta, letra) → Propiedad
- **Oficina**(<ins>cod_consorcio, portal, planta, letra</ins>, actividad) · (cod_consorcio, portal, planta, letra) → Propiedad
- **Sector**(<ins>nombre</ins>)
- **Empresa**(<ins>cuit</ins>, nombre, direccion, telefono, contacto, sector) · sector → Sector
- **Contrata**(<ins>cod_consorcio, cuit</ins>) · cod_consorcio → Consorcio, cuit → Empresa
- **Cuota**(<ins>nro_recibo</ins>, fecha, importe, cobrado, cod_consorcio, portal, planta, letra) · (cod_consorcio, portal, planta, letra) → Propiedad
- **Gasto**(<ins>cuit, nro_recibo</ins>, fecha, importe, cod_consorcio) · cuit → Empresa, (cod_consorcio, cuit) → Contrata

Un gasto apunta al par (consorcio, empresa) de `Contrata`: una empresa no le puede cobrar a un consorcio que no la contrató. Queda afuera que el presidente y los vocales sean dueños de algo en ese mismo consorcio.

## Organizaciones no gubernamentales

> De cada asociación se guarda su CUIT, denominación, dirección, provincia, tipo y si es de utilidad pública. Tiene socios, con fecha de alta y cuota mensual; trabajadores, que son asalariados o voluntarios, y proyectos, numerados dentro de la asociación, que pueden dividirse en subproyectos. Un trabajador puede estar en varios proyectos de un mismo país. Un socio no puede ser trabajador de la asociación.

<picture>
  <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="img/unidad-2/der-c3-phone-dark.svg">
  <source media="(max-width: 600px)" srcset="img/unidad-2/der-c3-phone-light.svg">
  <source media="(prefers-color-scheme: dark)" srcset="img/unidad-2/der-c3-dark.svg">
  <img src="img/unidad-2/der-c3-light.svg" alt="Socio integra Asociacion. Trabajador es empleado por una Asociacion y se asigna a Proyecto, que es una entidad débil de Asociacion y se compone de otros proyectos. Asalariado y Voluntario son Trabajador" width="100%">
</picture>

- La fecha de alta y la cuota son de `Integra`: alguien puede ser socio de dos asociaciones, con cuotas distintas.
- Proyecto es una **entidad débil**, porque su número se repite entre asociaciones. Un subproyecto es un proyecto, así que el vínculo es de Proyecto consigo mismo.
- El aporte anual no se guarda. Es un atributo derivado: la cuota mensual por doce.

**En tablas:** [`extra-ongs.sql`](../sql/modelos/extra-ongs.sql)

- **Asociacion**(<ins>cuit</ins>, denominacion, direccion, provincia, tipo, utilidad_publica)
- **Socio**(<ins>dni</ins>, nombre, direccion, provincia)
- **Integra**(<ins>cuit, dni</ins>, fecha_alta, cuota_mensual) · cuit → Asociacion, dni → Socio
- **Trabajador**(<ins>dni</ins>, nombre, fecha_ingreso, cuit, pais) · cuit → Asociacion
- **Asalariado**(<ins>dni</ins>, sueldo, cargo, seguro_social, impuestos) · dni → Trabajador
- **Voluntario**(<ins>dni</ins>, edad, profesion, horas) · dni → Trabajador
- **Proyecto**(<ins>cuit, nro</ins>, pais, zona, objetivo, beneficiarios, nro_principal) · cuit → Asociacion, (cuit, nro_principal) → Proyecto
- **Asignado**(<ins>dni, cuit, nro</ins>, pais) · (dni, cuit, pais) → Trabajador, (cuit, nro, pais) → Proyecto

Las tablas controlan una regla que el diagrama no puede: `Asignado` repite el país, y con dos claves foráneas compuestas todos los proyectos de un trabajador son del mismo país y de su asociación. Queda afuera que un socio no sea trabajador.
