-- 7.3 Código y descripción de los artículos con al menos diez ventas en julio
-- de 2020.

-- A sale is an invoice where the article appears. DISTINCT: the same invoice can
-- have it in two lines.
SELECT a.codart, a.descrip
FROM Articulos a
INNER JOIN Lineas_fac l ON a.codart = l.codart
INNER JOIN Facturas f ON l.codfac = f.codfac
WHERE f.fecha BETWEEN '2020-07-01' AND '2020-07-31'
GROUP BY a.codart, a.descrip
HAVING COUNT(DISTINCT f.codfac) >= 10;
