# SQL 學習計畫

## 你的電腦環境

| 項目 | 規格 |
|------|------|
| **CPU** | i7-12700 (12核20執行緒) |
| **RAM** | 32GB |
| **儲存** | 500GB SSD + 2TB HDD |
| **OS** | Windows 11 64-bit |
| **Python** | 3.13.7 |
| **Node.js** | 22.19.0 |
| **Git** | 2.54.0 |

## 為什麼選 SQLite？

- **免安裝** — Python 內建 `sqlite3`，直接可用
- **零配置** — 一個 `.db` 檔案就是一個資料庫
- **標準 SQL** — 語法跟 MySQL / PostgreSQL 80% 相通
- **輕量** — 不佔資源，適合專心學語法

## 開始使用

```bash
# 確認 sqlite3 可用
python -c "import sqlite3; print('SQLite', sqlite3.sqlite_version, 'ready')"
```

## 學習大綱

### 第一週：SQL 基礎

#### 1. 資料庫基本概念
- 什麼是資料庫、表格、欄位、列
- 資料型態：INTEGER, TEXT, REAL, BLOB, NULL
- 主鍵 (PRIMARY KEY) 與唯一值

#### 2. CREATE TABLE & INSERT

```sql
CREATE TABLE employees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    department TEXT,
    salary REAL,
    hire_date TEXT
);

INSERT INTO employees (name, department, salary, hire_date)
VALUES ('Alice', 'Engineering', 75000, '2024-01-15');
```

#### 3. SELECT 基本查詢

```sql
-- 查詢全部
SELECT * FROM employees;

-- 特定欄位
SELECT name, salary FROM employees;

-- 加上條件
SELECT * FROM employees WHERE salary > 50000;

-- 排序
SELECT * FROM employees ORDER BY salary DESC;

-- 限制筆數
SELECT * FROM employees LIMIT 5;

-- 模糊查詢
SELECT * FROM employees WHERE name LIKE 'A%';
```

#### 4. 聚合函數

```sql
SELECT
    department,
    COUNT(*) AS count,
    AVG(salary) AS avg_salary,
    MAX(salary) AS max_salary,
    MIN(salary) AS min_salary
FROM employees
GROUP BY department;
```

### 第二週：表格關聯

#### 5. 多表格設計

```sql
CREATE TABLE departments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    location TEXT
);

CREATE TABLE employees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary REAL
);
```

#### 6. JOIN

```sql
-- INNER JOIN
SELECT e.name, d.name AS department
FROM employees e
JOIN departments d ON e.dept_id = d.id;

-- LEFT JOIN（包含無部門的員工）
SELECT e.name, d.name AS department
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.id;
```

#### 7. 子查詢

```sql
-- 薪水高於平均的員工
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- EXISTS
SELECT * FROM departments d
WHERE EXISTS (
    SELECT 1 FROM employees e WHERE e.dept_id = d.id
);
```

### 第三週：進階操作

#### 8. UPDATE & DELETE

```sql
UPDATE employees SET salary = salary * 1.1 WHERE dept_id = 1;

DELETE FROM employees WHERE id = 5;
```

#### 9. Transaction

```sql
BEGIN TRANSACTION;

UPDATE accounts SET balance = balance - 1000 WHERE id = 1;
UPDATE accounts SET balance = balance + 1000 WHERE id = 2;

COMMIT;
-- 或 ROLLBACK;
```

#### 10. INDEX 與效能

```sql
CREATE INDEX idx_employees_dept ON employees(dept_id);

EXPLAIN QUERY PLAN SELECT * FROM employees WHERE dept_id = 1;
```

#### 11. VIEW

```sql
CREATE VIEW high_earners AS
SELECT name, salary, department
FROM employees
WHERE salary > 80000;

SELECT * FROM high_earners;
```

### 第四週：Python + SQLite 實戰

#### 12. Python 操作資料庫

```python
import sqlite3
import pandas as pd

# 連線
conn = sqlite3.connect("company.db")
cur = conn.cursor()

# 建立表格
cur.execute("""
    CREATE TABLE IF NOT EXISTS products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        price REAL,
        stock INTEGER
    )
""")

cur.execute("INSERT INTO products VALUES (NULL, 'Mouse', 299, 50)")
conn.commit()

# 用 pandas 讀取
df = pd.read_sql("SELECT * FROM products", conn)
print(df)

conn.close()
```

#### 13. 練習專案：簡易訂單系統

- `customers` 表格：id, name, email
- `products` 表格：id, name, price, stock
- `orders` 表格：id, customer_id, order_date
- `order_items` 表格：id, order_id, product_id, quantity

練習查詢：
- 每個客戶的總消費金額
- 熱門商品排行
- 庫存不足的商品
- 某月份的訂單統計

## 實用資源

### 線上練習
- **[SQLBolt](https://sqlbolt.com/)** — 互動式 SQL 教學（英文）
- **[SQLZoo](https://sqlzoo.net/)** — 線上練習題
- **[SQL Fiddle](http://sqlfiddle.com/)** — 線上測試 SQL

### 中文資源
- **[SQL 教程 - 廖雪峰](https://www.liaoxuefeng.com/wiki/1177760294764384)**
- **[W3School SQL 教程](https://www.w3school.com.cn/sql/index.asp)**

### 圖形化工具（選裝）

```bash
# DB Browser for SQLite — 可視化操作 .db 檔案
winget install -e --id DB-Browser-for-SQLite.DB-Browser-for-SQLite
```

## 驗收目標

完成以下查詢，代表你已掌握 SQL 基礎：

1. 找出各部門薪水前 3 高的員工
2. 計算每個客戶的總消費金額，列出前 10 名
3. 找出從未被購買過的商品
4. 按月統計營業額成長率
5. 找出同時買過 A 和 B 商品的客戶

## 建議學習時程

| 時間 | 主題 |
|------|------|
| 第 1 週 | 基本語法 (SELECT/INSERT/WHERE/GROUP BY) |
| 第 2 週 | 關聯查詢 (JOIN/子查詢) |
| 第 3 週 | 進階操作 (Transaction/Index/View) |
| 第 4 週 | Python 整合 + 練習專案 |
