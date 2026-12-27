-- 6.4 Nombre de los entrenadores que dirigieron al club donde juega el
-- futbolista de mayor edad.

-- "Donde juega" is the current team, the one with temporadas in NULL.
SELECT DISTINCT d.nombre
FROM Dirigio d
INNER JOIN JugoEn je ON d.noEquipo = je.noEquipo
INNER JOIN Jugador j ON je.noJugador = j.noJugador
WHERE je.temporadas IS NULL
  AND j.edad = (SELECT MAX(edad) FROM Jugador);
