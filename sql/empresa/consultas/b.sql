-- 4.b Encuentre los managerids de los gerentes que administran solo
-- departamentos con presupuesto mayor a $1.000.000.

-- Managers minus those who manage at least one department of 1M or less.
SELECT DISTINCT managerid
FROM Dept
WHERE managerid NOT IN (
    SELECT managerid
    FROM Dept
    WHERE budget <= 1000000
);
