-- 1.5 Encuentre los sids de Proveedores que provean cada parte.

-- Relational division by counting: a supplier qualifies when the number of
-- distinct parts it sells equals the number of parts that exist.
-- The same query written as a double negation ("there is no part it does not
-- sell") is:
--   SELECT p.sid FROM Proveedores p
--   WHERE NOT EXISTS (SELECT pt.pid FROM Parts pt
--                     EXCEPT
--                     SELECT c.pid FROM Catalog c WHERE c.sid = p.sid);
SELECT c.sid
FROM Catalog c
GROUP BY c.sid
HAVING COUNT(DISTINCT c.pid) = (SELECT COUNT(*) FROM Parts);
