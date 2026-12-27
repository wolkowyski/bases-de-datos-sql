-- 4.a Liste los nombres y las edades de cada empleado que trabaja tanto en el
-- departamento de Hardware como en el de Software.

-- Each subquery gives the employees of one department. The employee has to be in
-- both, so one WHERE with the two names would not work: each row has one.
SELECT E.ename, E.age
FROM Emp E
WHERE E.eid IN (
    SELECT W.eid
    FROM Works W JOIN Dept D ON W.did = D.did
    WHERE D.dname = 'Hardware'
)
AND E.eid IN (
    SELECT W.eid
    FROM Works W JOIN Dept D ON W.did = D.did
    WHERE D.dname = 'Software'
);
