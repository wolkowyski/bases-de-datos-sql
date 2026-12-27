-- 5.5 Muestre los géneros con más de cinco reproducciones en total, junto a
-- ese total.

SELECT c.genero, COUNT(*) AS reproducciones
FROM Cancion c
INNER JOIN Reproduccion r ON c.id_cancion = r.id_cancion
GROUP BY c.genero
HAVING COUNT(*) > 5;
