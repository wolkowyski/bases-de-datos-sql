-- 7.7 Ranking de los diez productos más vendidos en el primer semestre de
-- 2020, con el nombre y la cantidad vendida.

SELECT a.descrip, SUM(l.cant) AS vendidos
FROM Articulos a
INNER JOIN Lineas_fac l ON a.codart = l.codart
INNER JOIN Facturas f ON l.codfac = f.codfac
WHERE f.fecha BETWEEN '2020-01-01' AND '2020-06-30'
GROUP BY a.codart, a.descrip
ORDER BY vendidos DESC, a.descrip
LIMIT 10;
