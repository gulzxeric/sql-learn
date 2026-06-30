CREATE TABLE employees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    department TEXT,
    salary REAL,
    hire_date TEXT
);

INSERT INTO employees (name, department, salary, hire_date) VALUES ('Alice',   'Engineering', 75000, '2024-01-15');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Bob',     'Engineering', 82000, '2023-06-01');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Charlie', 'Sales',       65000, '2024-03-20');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Diana',   'Sales',       72000, '2023-11-10');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Eve',     'Marketing',   68000, '2024-07-01');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Frank',   'Marketing',   71000, '2024-02-14');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Grace',   'Engineering', 95000, '2022-09-05');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Henry',   'Sales',       58000, '2025-01-10');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Ivy',     NULL,          52000, '2025-04-01');
INSERT INTO employees (name, department, salary, hire_date) VALUES ('Jack',    'Engineering', 78000, '2024-05-22');