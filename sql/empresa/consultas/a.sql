-- 4.a Liste los nombres y las edades de cada empleado que trabaja tanto en el
-- departamento de Hardware como en el de Software.
--
-- Changed from the delivery: The subqueries now return W.eid. The delivered
-- version returned W.did, so it compared employee ids with department ids.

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
