-- 2.f Encuentre los eids de empleados que ganan el mayor salario.

SELECT eid
FROM Empleados
WHERE salary = (SELECT MAX(salary) FROM Empleados);
