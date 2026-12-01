-- 2.g Encuentre los eids de empleados que ganan el segundo mayor salario.

-- The second highest salary is the maximum among the salaries below the maximum.
SELECT eid
FROM Empleados
WHERE salary = (
    SELECT MAX(salary)
    FROM Empleados
    WHERE salary < (SELECT MAX(salary) FROM Empleados)
);
