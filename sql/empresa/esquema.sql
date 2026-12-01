-- Employees, departments and the share of time each employee works in them
-- (Guia TP SQL, exercise 4).
CREATE TABLE Emp (
    eid    INTEGER       PRIMARY KEY,
    ename  VARCHAR(40)   NOT NULL,
    age    INTEGER       NOT NULL,
    salary NUMERIC(10,2) NOT NULL
);

CREATE TABLE Dept (
    did       INTEGER       PRIMARY KEY,
    dname     VARCHAR(40)   NOT NULL,
    budget    NUMERIC(12,2) NOT NULL,
    managerid INTEGER       NOT NULL REFERENCES Emp (eid)
);

CREATE TABLE Works (
    eid      INTEGER NOT NULL REFERENCES Emp (eid),
    did      INTEGER NOT NULL REFERENCES Dept (did),
    pct_time INTEGER NOT NULL CHECK (pct_time BETWEEN 1 AND 100),
    PRIMARY KEY (eid, did)
);
