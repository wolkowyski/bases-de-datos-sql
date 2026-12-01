-- 1.4 Encuentre los sids de Proveedores que provean alguna parte roja y
-- alguna parte verde.

-- A single WHERE color = 'roja' AND color = 'verde' would never match: each
-- row has one color. The two conditions are on different rows, so we intersect.
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja'
INTERSECT
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'verde';
