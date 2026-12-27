-- Unit 2, scenario 3: customers, orders and products.
-- Not in the tables: every order has at least one product.
CREATE TABLE Cliente (
    DNI      INTEGER     PRIMARY KEY,
    nombre   VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE Pedido (
    id_pedido   INTEGER       PRIMARY KEY,
    fecha       DATE          NOT NULL,
    total       NUMERIC(12,2) NOT NULL,
    dni_cliente INTEGER       NOT NULL REFERENCES Cliente (DNI)
);

CREATE TABLE Producto (
    id_producto INTEGER       PRIMARY KEY,
    nombre      VARCHAR(40)   NOT NULL,
    tipo        VARCHAR(40)   NOT NULL,
    precio_u    NUMERIC(10,2) NOT NULL CHECK (precio_u > 0)
);

CREATE TABLE Incluye (
    id_pedido   INTEGER NOT NULL REFERENCES Pedido (id_pedido),
    id_producto INTEGER NOT NULL REFERENCES Producto (id_producto),
    cantidad    INTEGER NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (id_pedido, id_producto)
);
