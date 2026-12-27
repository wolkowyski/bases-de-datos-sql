-- 6.10 Indique cuál es el club por el que pasaron menos jugadores, y cuántos
-- fueron.

-- LEFT JOIN: a club without players has 0, and it would be the answer.
WITH JugadoresPorClub AS (
    SELECT e.noEquipo, e.nombre, COUNT(DISTINCT je.noJugador) AS jugadores
    FROM Equipo e
    LEFT JOIN JugoEn je ON e.noEquipo = je.noEquipo
    GROUP BY e.noEquipo, e.nombre
)
SELECT nombre, jugadores
FROM JugadoresPorClub
WHERE jugadores = (SELECT MIN(jugadores) FROM JugadoresPorClub);
