-- Suppliers, parts and catalog (Guia TP SQL, exercise 1).
CREATE TABLE Proveedores (
    sid     INTEGER     PRIMARY KEY,
    sname   VARCHAR(60) NOT NULL,
    address VARCHAR(80) NOT NULL
);

CREATE TABLE Parts (
    pid   INTEGER     PRIMARY KEY,
    pname VARCHAR(60) NOT NULL,
    color VARCHAR(20) NOT NULL
);

CREATE TABLE Catalog (
    sid  INTEGER       NOT NULL REFERENCES Proveedores (sid),
    pid  INTEGER       NOT NULL REFERENCES Parts (pid),
    cost NUMERIC(10,2) NOT NULL CHECK (cost > 0),
    PRIMARY KEY (sid, pid)
);
