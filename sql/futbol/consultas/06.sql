-- 6.6 Nombre de los jugadores que no jugaron en el América.

-- The question is about the player: a WHERE nombre <> 'América' would keep
-- whoever played there and also somewhere else.
SELECT j.nombre
FROM Jugador j
WHERE NOT EXISTS (
    SELECT 1
    FROM JugoEn je
    INNER JOIN Equipo e ON je.noEquipo = e.noEquipo
    WHERE je.noJugador = j.noJugador AND e.nombre = 'América'
);
