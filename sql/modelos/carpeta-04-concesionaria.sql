-- Unit 2, scenario 4: sales of a car dealer and their payments.
-- Pago is a weak entity: its key has the one of its sale, and it goes away with it.
-- Not in the tables: every sale has at least one vehicle.
CREATE TABLE Cliente (
    DNI      INTEGER     PRIMARY KEY,
    nombre   VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL,
    contacto VARCHAR(80) NOT NULL
);

CREATE TABLE Venta (
    id_venta    INTEGER       PRIMARY KEY,
    fecha       DATE          NOT NULL,
    total       NUMERIC(14,2) NOT NULL,
    dni_cliente INTEGER       NOT NULL REFERENCES Cliente (DNI)
);

CREATE TABLE Vehiculo (
    id_auto  INTEGER     PRIMARY KEY,
    marca    VARCHAR(40) NOT NULL,
    modelo   VARCHAR(40) NOT NULL,
    id_venta INTEGER     NOT NULL REFERENCES Venta (id_venta)
);

CREATE TABLE Pago (
    id_venta INTEGER       NOT NULL REFERENCES Venta (id_venta) ON DELETE CASCADE,
    nro_pago INTEGER       NOT NULL,
    fecha    DATE          NOT NULL,
    monto    NUMERIC(14,2) NOT NULL CHECK (monto > 0),
    PRIMARY KEY (id_venta, nro_pago)
);
