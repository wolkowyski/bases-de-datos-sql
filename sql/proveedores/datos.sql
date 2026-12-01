-- Sample data designed so that every query has a non-trivial answer:
--   Yosemite Sham supplies every part, and two of them tie as its most expensive (300).
--   Acme Widget only reaches exercise 3 through its address: it sells no red part.
--   Big Red Tool supplies every red part but no green one.
--   Perfunctory Parts supplies every green part but only one of the red ones.
--   Blue Only sells no red or green part at all.
--   Part 5 is the only one that every supplier sells below 200. Part 8 is sold
--   by everyone too, but Big Red Tool charges exactly 200 for it.
INSERT INTO Proveedores (sid, sname, address) VALUES
    (1, 'Yosemite Sham',     'Av. 9 de Julio 1200'),
    (2, 'Acme Widget',       '221 Packer Street'),
    (3, 'Big Red Tool',      'French 414'),
    (4, 'Perfunctory Parts', 'Av. Alberdi 50'),
    (5, 'Blue Only',         'Calle Azul 7');

INSERT INTO Parts (pid, pname, color) VALUES
    (1, 'Tornillo',        'roja'),
    (2, 'Tuerca',          'roja'),
    (3, 'Arandela',        'verde'),
    (4, 'Bulon',           'verde'),
    (5, 'Clavo',           'azul'),
    (6, 'Resorte',         'azul'),
    (7, 'Junta',           'negra'),
    (8, 'Arandela grower', 'azul');

INSERT INTO Catalog (sid, pid, cost) VALUES
    (1, 1, 150), (1, 2, 300), (1, 3,  80), (1, 4, 300),
    (1, 5, 100), (1, 6,  45), (1, 7,  20), (1, 8,  50),
    (2, 3, 210), (2, 5,  90), (2, 8,  60),
    (3, 1, 120), (3, 2, 250), (3, 5, 110), (3, 8, 200),
    (4, 1, 130), (4, 3,  70), (4, 4,  60), (4, 5,  95), (4, 8,  55),
    (5, 5, 105), (5, 6,  40), (5, 8,  58);
