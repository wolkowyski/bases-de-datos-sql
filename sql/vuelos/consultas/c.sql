-- 2.c Encuentre los aids de todos los aviones que pueden ser usados para
-- vuelos sin escala desde Bonn hasta Madras.

-- "from" and "to" are reserved words, so they go in quotes. PostgreSQL accepts
-- V.from without them, but SQLite does not.
SELECT DISTINCT A.aid
FROM Avión A
JOIN Vuelos V ON A.cruisingrange >= V.distance
WHERE V."from" = 'Bonn' AND V."to" = 'Madras';
