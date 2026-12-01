-- 4.d Encuentre los managerids de los gerentes que controlan más de
-- $5.000.000.

SELECT managerid
FROM Dept
GROUP BY managerid
HAVING SUM(budget) > 5000000;
