-- 1.11 Encuentre los pids de las partes más caras provistas por el proveedor
-- llamado Yosemite Sham.

-- Comparing against MAX keeps every part tied for the highest price. DISTINCT:
-- two suppliers with that name could sell the same part at that price.
SELECT DISTINCT c.pid
FROM Catalog c
INNER JOIN Proveedores p ON c.sid = p.sid
WHERE p.sname = 'Yosemite Sham'
  AND c.cost = (
      SELECT MAX(c2.cost)
      FROM Catalog c2
      INNER JOIN Proveedores p2 ON c2.sid = p2.sid
      WHERE p2.sname = 'Yosemite Sham'
  );
