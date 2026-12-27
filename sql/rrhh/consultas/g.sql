-- 8.g Liste los nombres de los empleados que empezaron a trabajar en Ventas en
-- el primer semestre de 2020.

SELECT DISTINCT E.enombre
FROM Empleados E
JOIN TrabajanEn T ON E.ide = T.ide
JOIN Departamentos D ON T.idd = D.idd
WHERE D.dnombre = 'Ventas'
  AND T.desde BETWEEN '2020-01-01' AND '2020-06-30';
