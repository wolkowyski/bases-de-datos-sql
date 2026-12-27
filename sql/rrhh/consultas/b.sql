-- 8.b Encuentre los idadm de los gerentes que administran solo departamentos
-- con presupuesto mayor a $10.000.000.

-- idadm accepts NULL, so the departments without a manager are left out first.
SELECT idadm
FROM Departamentos
WHERE idadm IS NOT NULL
GROUP BY idadm
HAVING MIN(presupuesto) > 10000000;
