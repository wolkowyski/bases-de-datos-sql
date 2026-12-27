-- 5.3 Indique cuántas canciones hay de cada género, de mayor a menor.

SELECT genero, COUNT(*) AS canciones
FROM Cancion
GROUP BY genero
ORDER BY canciones DESC, genero;
