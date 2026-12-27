-- Students, classes, enrollments and faculty (Guia TP SQL, exercise 3).
-- Class.name says NOT NULL because SQLite lets a NULL into a text primary key.
CREATE TABLE Student (
    snum  INTEGER     PRIMARY KEY,
    sname VARCHAR(40) NOT NULL,
    major VARCHAR(40) NOT NULL,
    level VARCHAR(2)  NOT NULL,
    age   INTEGER     NOT NULL
);

CREATE TABLE Faculty (
    fid    INTEGER     PRIMARY KEY,
    fname  VARCHAR(40) NOT NULL,
    deptid INTEGER     NOT NULL
);

CREATE TABLE Class (
    name     VARCHAR(40) NOT NULL PRIMARY KEY,
    meets_at VARCHAR(20) NOT NULL,
    room     VARCHAR(10) NOT NULL,
    fid      INTEGER     NOT NULL REFERENCES Faculty (fid)
);

CREATE TABLE Inscripto (
    snum  INTEGER     NOT NULL REFERENCES Student (snum),
    cname VARCHAR(40) NOT NULL REFERENCES Class (name),
    PRIMARY KEY (snum, cname)
);
