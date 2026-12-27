-- 8.a Liste el nombre y el salario de los empleados que trabajan, o
-- trabajaron, en I+D y también en Innovación Productiva.

SELECT E.enombre, E.salario
FROM Empleados E
WHERE E.ide IN (
    SELECT T.ide
    FROM TrabajanEn T JOIN Departamentos D ON T.idd = D.idd
    WHERE D.dnombre = 'I+D'
)
AND E.ide IN (
    SELECT T.ide
    FROM TrabajanEn T JOIN Departamentos D ON T.idd = D.idd
    WHERE D.dnombre = 'Innovación Productiva'
);
