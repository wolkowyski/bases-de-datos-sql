-- 1.7 Encuentre los sids de Proveedores que provean cada parte verde o roja.

-- Division by the set of parts that are red or green (one single set).
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja' OR pt.color = 'verde'
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (
    SELECT COUNT(*)
    FROM Parts
    WHERE color = 'roja' OR color = 'verde'
);
