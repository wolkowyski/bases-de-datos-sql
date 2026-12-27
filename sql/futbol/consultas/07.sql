-- 6.7 Nombre de los jugadores y de los entrenadores que pasaron por todos los
-- equipos.

-- Two divisions, one for the players and another one for the coaches.
SELECT j.nombre
FROM Jugador j
WHERE NOT EXISTS (
    SELECT e.noEquipo FROM Equipo e
    EXCEPT
    SELECT je.noEquipo FROM JugoEn je WHERE je.noJugador = j.noJugador
)
UNION
SELECT en.nombre
FROM Entrenador en
WHERE NOT EXISTS (
    SELECT e.noEquipo FROM Equipo e
    EXCEPT
    SELECT d.noEquipo FROM Dirigio d WHERE d.nombre = en.nombre
);
