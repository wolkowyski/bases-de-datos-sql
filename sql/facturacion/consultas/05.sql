-- 7.5 Código y descripción de los artículos vendidos alguna vez con un
-- descuento mayor que el promedio.

-- The discount of an article is the one of the line, not the one of the invoice.
SELECT DISTINCT a.codart, a.descrip
FROM Articulos a
INNER JOIN Lineas_fac l ON a.codart = l.codart
WHERE l.dto > (SELECT AVG(dto) FROM Lineas_fac);
