-- 8.e Busque los empleados que trabajan, o trabajaron, en todos los
-- departamentos y liste sus nombres y salarios.

SELECT E.enombre, E.salario
FROM Empleados E
WHERE NOT EXISTS (
    SELECT D.idd FROM Departamentos D
    EXCEPT
    SELECT T.idd FROM TrabajanEn T WHERE T.ide = E.ide
);
