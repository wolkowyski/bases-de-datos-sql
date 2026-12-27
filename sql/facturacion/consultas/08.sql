-- 7.8 Nombre de los jefes que tienen vendedores en todos los pueblos de
-- Corrientes y del Chaco.

-- A division: a boss qualifies when no town of those two provinces is left after
-- removing the ones where his sellers live.
SELECT j.nombre
FROM Vendedores j
WHERE NOT EXISTS (
    SELECT p.codpue
    FROM Pueblos p
    INNER JOIN Provincias pr ON p.codpro = pr.codpro
    WHERE pr.nombre IN ('Corrientes', 'Chaco')
    EXCEPT
    SELECT v.codpue FROM Vendedores v WHERE v.codjefe = j.codven
);
