-- 1.1 Encuentre los snombres de Proveedores que provean alguna parte roja.

SELECT DISTINCT p.sname
FROM Proveedores p
INNER JOIN Catalog c ON p.sid = c.sid
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja';
