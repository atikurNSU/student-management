-- Tables for Student Management. server.js runs this file when it starts.
CREATE TABLE IF NOT EXISTS students (
  id         TEXT PRIMARY KEY CHECK (length(id) BETWEEN 6 AND 12 AND id NOT GLOB '*[^0-9]*'),
  name       TEXT NOT NULL CHECK (name <> ''),
  department TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS marks (
  student_id TEXT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  course     TEXT NOT NULL,
  mark       REAL NOT NULL CHECK (mark BETWEEN 0 AND 100),
  PRIMARY KEY (student_id, course)
);
CREATE TABLE IF NOT EXISTS attendance (
  student_id TEXT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  week       INTEGER NOT NULL,
  present    INTEGER NOT NULL CHECK (present IN (0, 1)),
  PRIMARY KEY (student_id, week)
);
