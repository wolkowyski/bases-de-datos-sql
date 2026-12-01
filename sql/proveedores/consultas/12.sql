-- 1.12 Encuentre los pids de partes provistas por cada proveedor a menos de
-- $200. (Si algún proveedor no provee la parte o cobra $200 o más, la parte
-- no se lista.)

-- Every supplier must sell the part (division by Proveedores) and even the
-- most expensive of those prices must be below 200.
SELECT pid
FROM Catalog
GROUP BY pid
HAVING COUNT(DISTINCT sid) = (SELECT COUNT(*) FROM Proveedores)
   AND MAX(cost) < 200;
