-- 2.c Encuentre los aids de todos los aviones que pueden ser usados para
-- vuelos sin escala desde Bonn hasta Madras.
--
-- Changed from the delivery: "from" and "to" are now quoted: they are
-- reserved words and the delivered query did not run.

SELECT DISTINCT A.aid
FROM Avión A
JOIN Vuelos V ON A.cruisingrange >= V.distance
WHERE V."from" = 'Bonn' AND V."to" = 'Madras';
