-- 1.6 Encuentre los sids de Proveedores que provean cada parte roja.

SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja'
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (
    SELECT COUNT(*)
    FROM Parts
    WHERE color = 'roja'
);
