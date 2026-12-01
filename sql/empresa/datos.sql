-- Sample data:
--   Martin is the only one who works in both Hardware and Software.
--   Laura manages two departments (5.5M in total, the largest), Martin manages
--   one of 5.2M and Oscar manages one under 1M.
INSERT INTO Emp (eid, ename, age, salary) VALUES
    (1, 'Laura',  45,  90000),
    (2, 'Martin', 38,  70000),
    (3, 'Nora',   29,  50000),
    (4, 'Oscar',  50, 120000),
    (5, 'Paula',  33,  60000);

INSERT INTO Dept (did, dname, budget, managerid) VALUES
    (1, 'Hardware',   800000, 4),
    (2, 'Software',  3000000, 1),
    (3, 'Ventas',    2500000, 1),
    (4, 'Marketing', 5200000, 2),
    (5, 'Soporte',   1500000, 5);

INSERT INTO Works (eid, did, pct_time) VALUES
    (2, 1, 50), (2, 2, 50),
    (3, 2, 100),
    (1, 2, 60), (1, 3, 40),
    (4, 1, 100),
    (5, 5, 100);
