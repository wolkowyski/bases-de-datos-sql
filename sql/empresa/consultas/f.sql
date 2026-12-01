-- 4.f Encuentre los enames de los gerentes que administran solo departamentos
-- con presupuestos de más de $1.000.000, pero al menos uno de ellos con
-- presupuesto menor a $5.000.000.

-- "Only departments over 1M" means the smallest one is over 1M, and
-- "at least one under 5M" means the smallest one is under 5M.
SELECT E.ename
FROM Emp E
JOIN Dept D ON E.eid = D.managerid
GROUP BY E.eid, E.ename
HAVING MIN(D.budget) > 1000000
   AND MIN(D.budget) < 5000000;
