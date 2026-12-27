-- Unit 3, normalization: who treats each injury for each health insurer, to
-- fifth normal form. The key of Atiende is the three columns.
CREATE TABLE Atiende (
    profesional VARCHAR(40) NOT NULL,
    obra_social VARCHAR(40) NOT NULL,
    lesion      VARCHAR(40) NOT NULL,
    PRIMARY KEY (profesional, obra_social, lesion)
);

INSERT INTO Atiende VALUES
    ('Paz',  'Norte', 'rodilla'),
    ('Ríos', 'Sur',   'columna'),
    ('Sosa', 'Norte', 'columna'),
    ('Sosa', 'Norte', 'rodilla'),
    ('Sosa', 'Sur',   'columna');

CREATE TABLE Trabaja_con (
    profesional VARCHAR(40) NOT NULL,
    obra_social VARCHAR(40) NOT NULL,
    PRIMARY KEY (profesional, obra_social)
);

CREATE TABLE Trata (
    profesional VARCHAR(40) NOT NULL,
    lesion      VARCHAR(40) NOT NULL,
    PRIMARY KEY (profesional, lesion)
);

CREATE TABLE Cubre (
    obra_social VARCHAR(40) NOT NULL,
    lesion      VARCHAR(40) NOT NULL,
    PRIMARY KEY (obra_social, lesion)
);

INSERT INTO Trabaja_con SELECT DISTINCT profesional, obra_social FROM Atiende;
INSERT INTO Trata       SELECT DISTINCT profesional, lesion FROM Atiende;
INSERT INTO Cubre       SELECT DISTINCT obra_social, lesion FROM Atiende;
