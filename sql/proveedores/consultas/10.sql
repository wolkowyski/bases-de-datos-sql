-- 1.10 Encuentre los pids de partes provistas por al menos dos proveedores
-- diferentes.

SELECT pid
FROM Catalog
GROUP BY pid
HAVING COUNT(DISTINCT sid) >= 2;
