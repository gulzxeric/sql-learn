CREATE TABLE departments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    location TEXT
);

INSERT INTO departments (name, location) VALUES ('Engineering', 'Taipei');
INSERT INTO departments (name, location) VALUES ('Marketing', 'Kaohsiung');
INSERT INTO departments (name, location) VALUES ('Sales', 'Taichung');
INSERT INTO departments (name, location) VALUES ('HR', 'Tainan');

CREATE TABLE employees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary REAL
);

INSERT INTO employees (name, dept_id, salary) VALUES ('Alice', 1, 75000);
INSERT INTO employees (name, dept_id, salary) VALUES ('Bob', 1, 82000);
INSERT INTO employees (name, dept_id, salary) VALUES ('Carol', 2, 65000);
INSERT INTO employees (name, dept_id, salary) VALUES ('David', 2, 72000);
INSERT INTO employees (name, dept_id, salary) VALUES ('Eve', 3, 58000);
INSERT INTO employees (name, dept_id, salary) VALUES ('Frank', 3, 71000);
INSERT INTO employees (name, dept_id, salary) VALUES ('Grace', NULL, 52000);