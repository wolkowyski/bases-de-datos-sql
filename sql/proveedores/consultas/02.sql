-- 1.2 Encuentre los sids de Proveedores que provean alguna parte roja o
-- verde.

SELECT DISTINCT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja' OR pt.color = 'verde';
