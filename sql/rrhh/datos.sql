-- Sample data:
--   Fermín worked in the eight departments. Damián went back to I+D: two rows.
--   Abril and Bautista tie: each one manages 26 million in total.
--   Bautista also has a department under 10 million, and Damián has one of
--   exactly 10 million.
--   Archivo and Museo have no manager, and nobody works in Museo now.
--   In Ventas, only two of the five dates are in the first half of 2020.
INSERT INTO Empleados (ide, enombre, fecha_nacimiento, salario) VALUES
    (1, 'Abril',    '1980-05-10',  900000),
    (2, 'Bautista', '1990-12-27',  700000),
    (3, 'Celeste',  '1975-12-28', 1200000),
    (4, 'Damián',   '1988-02-29',  650000),
    (5, 'Emilia',   '2000-07-01',  500000),
    (6, 'Fermín',   '1995-03-03',  550000);

INSERT INTO Departamentos (idd, dnombre, presupuesto, idadm) VALUES
    (1, 'I+D',                   12000000, 1),
    (2, 'Innovación Productiva', 14000000, 1),
    (3, 'Ventas',                 8000000, 2),
    (4, 'Compras',               18000000, 2),
    (5, 'Legales',               20000000, 3),
    (6, 'Archivo',                3000000, NULL),
    (7, 'Depósito',              10000000, 4),
    (8, 'Museo',                  1000000, NULL);

INSERT INTO TrabajanEn (ide, idd, desde, hasta) VALUES
    (1, 1, '2010-03-01', '2020-06-30'), (1, 3, '2020-07-01', NULL),
    (2, 3, '2020-06-30', NULL),
    (3, 6, '2010-01-01', '2012-12-31'), (3, 5, '2013-01-01', NULL),
    (4, 1, '2015-02-01', '2016-02-01'), (4, 1, '2018-02-01', '2019-12-31'),
    (4, 3, '2020-01-01', '2021-12-31'), (4, 6, '2022-01-01', NULL),
    (5, 1, '2020-01-01', '2021-01-31'), (5, 2, '2021-02-01', NULL),
    (6, 1, '2013-01-01', '2013-12-31'), (6, 2, '2014-01-01', '2014-12-31'),
    (6, 8, '2015-01-01', '2016-12-31'), (6, 4, '2017-01-01', '2017-12-31'),
    (6, 5, '2018-01-01', '2018-12-31'), (6, 7, '2019-01-01', '2019-12-30'),
    (6, 3, '2019-12-31', '2021-12-31'), (6, 6, '2022-01-01', NULL);
