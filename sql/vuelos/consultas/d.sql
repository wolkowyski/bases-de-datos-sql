-- 2.d Identifique los vuelos que pueden ser piloteados por cada piloto cuyo
-- salario sea mayor a $100,000.
--
-- Changed from the delivery: Rewritten as a relational division, the same way
-- the group solved it in relational algebra (unit 4). The delivered query
-- listed every (pilot, flight) pair instead of the flights that all of those
-- pilots can fly.

-- A flight qualifies when there is no well-paid pilot who cannot fly it.
-- Only employees with a certification are pilots (Diego earns 150,000 but is
-- not a pilot, so he must not be counted).
SELECT V.flno
FROM Vuelos V
WHERE NOT EXISTS (
    SELECT 1
    FROM Empleados E
    WHERE E.salary > 100000
      AND E.eid IN (SELECT eid FROM Certificados)
      AND NOT EXISTS (
          SELECT 1
          FROM Certificados C
          JOIN Avión A ON A.aid = C.aid
          WHERE C.eid = E.eid
            AND A.cruisingrange >= V.distance
      )
);
