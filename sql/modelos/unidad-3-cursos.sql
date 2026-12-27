-- Unit 3, exercise 7: students, faculty, courses and rooms, with their foreign keys.
-- The CHECK of Students and the UNIQUE of Meets_In are the examples of other
-- constraints: an age that makes sense, and no two courses in a room at once.
CREATE TABLE Students (
    sid   VARCHAR(20)  NOT NULL PRIMARY KEY,
    name  VARCHAR(40)  NOT NULL,
    login VARCHAR(40)  NOT NULL UNIQUE,
    age   INTEGER      CHECK (age >= 16),
    gpa   NUMERIC(3,2)
);

CREATE TABLE Faculty (
    fid   VARCHAR(20)   NOT NULL PRIMARY KEY,
    fname VARCHAR(40)   NOT NULL,
    sal   NUMERIC(12,2)
);

CREATE TABLE Courses (
    cid     VARCHAR(20) NOT NULL PRIMARY KEY,
    cname   VARCHAR(40) NOT NULL,
    credits INTEGER
);

CREATE TABLE Rooms (
    rno      INTEGER     PRIMARY KEY,
    address  VARCHAR(80),
    capacity INTEGER
);

CREATE TABLE Enrolled (
    sid   VARCHAR(20) NOT NULL REFERENCES Students (sid),
    cid   VARCHAR(20) NOT NULL REFERENCES Courses (cid),
    grade VARCHAR(2),
    PRIMARY KEY (sid, cid)
);

CREATE TABLE Teaches (
    fid VARCHAR(20) NOT NULL REFERENCES Faculty (fid),
    cid VARCHAR(20) NOT NULL REFERENCES Courses (cid),
    PRIMARY KEY (fid, cid)
);

CREATE TABLE Meets_In (
    cid  VARCHAR(20) NOT NULL REFERENCES Courses (cid),
    rno  INTEGER     NOT NULL REFERENCES Rooms (rno),
    time VARCHAR(20) NOT NULL,
    PRIMARY KEY (cid, rno, time),
    UNIQUE (rno, time)
);
