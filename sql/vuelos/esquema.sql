-- Flights, aircraft, certifications and employees (Guia TP SQL, exercise 2).
-- "from" and "to" are reserved words in SQL, so they must always be quoted.
CREATE TABLE Vuelos (
    flno     INTEGER     PRIMARY KEY,
    "from"   VARCHAR(40) NOT NULL,
    "to"     VARCHAR(40) NOT NULL,
    distance INTEGER     NOT NULL,
    departs  TIME        NOT NULL,
    arrives  TIME        NOT NULL
);

CREATE TABLE Avión (
    aid           INTEGER     PRIMARY KEY,
    aname         VARCHAR(40) NOT NULL,
    cruisingrange INTEGER     NOT NULL
);

CREATE TABLE Empleados (
    eid    INTEGER     PRIMARY KEY,
    ename  VARCHAR(40) NOT NULL,
    salary INTEGER     NOT NULL
);

CREATE TABLE Certificados (
    eid INTEGER NOT NULL REFERENCES Empleados (eid),
    aid INTEGER NOT NULL REFERENCES Avión (aid),
    PRIMARY KEY (eid, aid)
);
