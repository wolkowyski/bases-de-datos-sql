-- Unit 3, normalization: what each pizzeria makes and where it delivers, to
-- fourth normal form. The key of Reparte is the three columns.
CREATE TABLE Reparte (
    pizzeria VARCHAR(40) NOT NULL,
    masa     VARCHAR(20) NOT NULL,
    zona     VARCHAR(40) NOT NULL,
    PRIMARY KEY (pizzeria, masa, zona)
);

INSERT INTO Reparte VALUES
    ('Don Luis', 'fina',    'Barranqueras'),
    ('Don Luis', 'fina',    'Resistencia'),
    ('Don Luis', 'gruesa',  'Barranqueras'),
    ('Don Luis', 'gruesa',  'Resistencia'),
    ('La Norte', 'fina',    'Corrientes'),
    ('La Norte', 'rellena', 'Corrientes');

CREATE TABLE Masas (
    pizzeria VARCHAR(40) NOT NULL,
    masa     VARCHAR(20) NOT NULL,
    PRIMARY KEY (pizzeria, masa)
);

CREATE TABLE Zonas (
    pizzeria VARCHAR(40) NOT NULL,
    zona     VARCHAR(40) NOT NULL,
    PRIMARY KEY (pizzeria, zona)
);

INSERT INTO Masas SELECT DISTINCT pizzeria, masa FROM Reparte;
INSERT INTO Zonas SELECT DISTINCT pizzeria, zona FROM Reparte;
