-- Sample data. Pilots are the employees with at least one certification.
--   Diego and Elena are not pilots, but Diego ties for the highest salary and
--   Elena ties for the second highest.
--   Ana is certified for four aircraft (the most) and Bruno for exactly three.
--   Only Ana and Bruno are pilots earning more than 100,000. Bruno cannot fly
--   flight 105 because none of his aircraft has the range.
INSERT INTO Avión (aid, aname, cruisingrange) VALUES
    (1, 'Boeing 737-800',      5600),
    (2, 'Boeing 747-400',     13000),
    (3, 'Airbus A320',         6100),
    (4, 'Embraer E190',        4500),
    (5, 'Cessna 208 Caravan',  1700),
    (6, 'Airbus A380',        15000);

INSERT INTO Empleados (eid, ename, salary) VALUES
    (1, 'Ana',     150000),
    (2, 'Bruno',   120000),
    (3, 'Carla',    90000),
    (4, 'Diego',   150000),
    (5, 'Elena',   120000),
    (6, 'Facundo',  60000);

INSERT INTO Certificados (eid, aid) VALUES
    (1, 1), (1, 2), (1, 3), (1, 6),
    (2, 3), (2, 4), (2, 5),
    (3, 4), (3, 5),
    (6, 5);

INSERT INTO Vuelos (flno, "from", "to", distance, departs, arrives) VALUES
    (101, 'Bonn',         'Madras',        6000, '08:00', '17:30'),
    (103, 'Madras',       'Bonn',          6000, '20:00', '06:10'),
    (104, 'Resistencia',  'Buenos Aires',   800, '07:15', '08:45'),
    (105, 'Buenos Aires', 'Madrid',       10000, '22:00', '14:30'),
    (106, 'Corrientes',   'Resistencia',     20, '12:00', '12:20');
