-- 1.9 Encuentre los pares de sids tal que el proveedor con el primer sid
-- cobre más por alguna parte que el proveedor con el segundo sid.
--
-- Changed from the delivery: DISTINCT added: without it a pair is repeated
-- once for every part where the first supplier is more expensive.

SELECT DISTINCT c1.sid AS sid_1, c2.sid AS sid_2
FROM Catalog c1
INNER JOIN Catalog c2 ON c1.pid = c2.pid
WHERE c1.cost > c2.cost;
