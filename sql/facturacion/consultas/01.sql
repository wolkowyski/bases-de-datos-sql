-- 7.1 Nombre de los clientes a los que se les hizo alguna factura con un IVA
-- del 11 % durante 2020.

SELECT DISTINCT c.nombre
FROM Clientes c
INNER JOIN Facturas f ON c.codcli = f.codcli
WHERE f.iva = 11
  AND f.fecha BETWEEN '2020-01-01' AND '2020-12-31';
