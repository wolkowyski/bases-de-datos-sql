-- 7.4 Nombre de los vendedores que hicieron ventas en todos los meses de 2019.

-- A division by counting: the twelve months of the year are the divisor.
SELECT v.nombre
FROM Vendedores v
INNER JOIN Facturas f ON v.codven = f.codven
WHERE f.fecha BETWEEN '2019-01-01' AND '2019-12-31'
GROUP BY v.codven, v.nombre
HAVING COUNT(DISTINCT SUBSTR(CAST(f.fecha AS VARCHAR(10)), 6, 2)) = 12;
