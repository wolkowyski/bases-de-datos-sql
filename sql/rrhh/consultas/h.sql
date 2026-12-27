-- 8.h Para los departamentos que no tienen administrador, liste el nombre, el
-- presupuesto y el salario promedio de sus empleados actuales.

-- The condition on hasta goes in the ON. In the WHERE it would drop the
-- departments where nobody works now.
SELECT D.dnombre, D.presupuesto, AVG(E.salario) AS salario_promedio
FROM Departamentos D
LEFT JOIN TrabajanEn T ON D.idd = T.idd AND T.hasta IS NULL
LEFT JOIN Empleados E ON T.ide = E.ide
WHERE D.idadm IS NULL
GROUP BY D.idd, D.dnombre, D.presupuesto;
