-- 6.5 Nombre de los futbolistas que jugaron en más de cinco equipos.

-- DISTINCT: someone who comes back to a team has another row, not another team.
SELECT j.nombre
FROM Jugador j
INNER JOIN JugoEn je ON j.noJugador = je.noJugador
GROUP BY j.noJugador, j.nombre
HAVING COUNT(DISTINCT je.noEquipo) > 5;
