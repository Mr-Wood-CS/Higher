-- SQLite. Run this script in a new, empty practice database.
PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE Member (
    MemberID INTEGER PRIMARY KEY CHECK (MemberID BETWEEN 1 AND 9999),
    FirstName TEXT NOT NULL CHECK (length(trim(FirstName)) > 0 AND length(FirstName) <= 30),
    Surname TEXT NOT NULL CHECK (length(trim(Surname)) > 0 AND length(Surname) <= 30),
    Town TEXT NOT NULL CHECK (length(trim(Town)) > 0 AND length(Town) <= 30)
);

CREATE TABLE Activity (
    ActivityID INTEGER PRIMARY KEY CHECK (ActivityID BETWEEN 1 AND 9999),
    ActivityName TEXT NOT NULL CHECK (length(trim(ActivityName)) > 0 AND length(ActivityName) <= 40),
    ActivityDate TEXT NOT NULL CHECK (
        length(ActivityDate) = 10 AND date(ActivityDate, '+0 days') IS ActivityDate
    ),
    StartTime TEXT NOT NULL CHECK (
        length(StartTime) = 5 AND StartTime GLOB '[0-2][0-9]:[0-5][0-9]'
        AND StartTime <= '23:59'
    ),
    FeePence INTEGER NOT NULL CHECK (
        typeof(FeePence) = 'integer' AND FeePence BETWEEN 0 AND 5000
    ),
    Indoors INTEGER NOT NULL CHECK (Indoors IN (0, 1))
);

CREATE TABLE Registration (
    MemberID INTEGER NOT NULL REFERENCES Member(MemberID),
    ActivityID INTEGER NOT NULL REFERENCES Activity(ActivityID),
    Status TEXT NOT NULL CHECK (Status IN ('Confirmed', 'Waitlist')),
    Note TEXT CHECK (length(Note) <= 60),
    PRIMARY KEY (MemberID, ActivityID)
);

INSERT INTO Member (MemberID, FirstName, Surname, Town)
VALUES (1, 'Max', 'Khan', 'Paisley'),
       (2, 'Maya', 'Khan', 'Renfrew'),
       (3, 'Mia', 'Brown', 'Paisley'),
       (4, 'Iona', 'Shaw', 'Renfrew');

INSERT INTO Activity (ActivityID, ActivityName, ActivityDate, StartTime, FeePence, Indoors)
VALUES (101, 'Art Club', '2026-06-01', '16:00', 400, 1),
       (102, 'Climbing', '2026-06-30', '17:00', 700, 0),
       (103, 'Music Workshop', '2026-07-01', '16:30', 500, 1);

INSERT INTO Registration (MemberID, ActivityID, Status, Note)
VALUES (1, 101, 'Confirmed', 'Bring apron'),
       (1, 103, 'Waitlist', NULL),
       (2, 102, 'Confirmed', NULL),
       (3, 101, 'Confirmed', NULL),
       (3, 103, 'Confirmed', NULL),
       (4, 102, 'Waitlist', 'Call back');

COMMIT;
