-- 1.3 Encuentre los sids de Proveedores que provean alguna parte roja o vivan
-- en "221 Packer Street".

-- UNION already removes duplicates, so no DISTINCT is needed.
SELECT p.sid
FROM Proveedores p
WHERE p.address = '221 Packer Street'
UNION
SELECT c.sid
FROM Catalog c
INNER JOIN Parts pt ON c.pid = pt.pid
WHERE pt.color = 'roja';
