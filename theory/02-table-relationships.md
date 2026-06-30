# 第 2 课：表格關聯

## 為什麼要分表格？

```
❌ 一個表格（資料重複）
┌────────┬───────────┬──────────┐
│ Alice  │ Engineering│ Taipei   │
│ Bob    │ Engineering│ Taipei   │
│ Carol  │ Marketing  │ Kaohsiung│
│ David  │ Marketing  │ Kaohsiung│
└────────┴───────────┴──────────┘
         ↑ 部門名字和地點一直重複寫

✅ 兩個表格（資料只存一次）
employees                    departments
┌──────┬────────┬────────┐  ┌────┬────────────┬───────────┐
│ id   │ name   │ dept_id│  │ id │ name       │ location  │
├──────┼────────┼────────┤  ├────┼────────────┼───────────┤
│ 1    │ Alice  │  1     │  │ 1  │ Engineering│ Taipei    │
│ 2    │ Bob    │  1     │  │ 2  │ Marketing  │ Kaohsiung │
│ 3    │ Carol  │  2     │  └────┴────────────┴───────────┘
│ 4    │ David  │  2     │
└──────┴────────┴────────┘
```

好處：
- **節省空間** — 部門名稱只存一次
- **避免錯誤** — 不會打錯 "Engineering"
- **更新方便** — 部門改名只要改一處
- **查詢彈性** — 可以問「哪個部門沒人？」

## 外鍵 (FOREIGN KEY)

外鍵是用來連結兩個表格的欄位。

```sql
CREATE TABLE departments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    location TEXT
);

CREATE TABLE employees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(id),  -- 外鍵
    salary REAL
);
```

`dept_id` 對應到 `departments.id`，意思是：「每個員工都屬於某個部門」。

## JOIN — 把兩個表格兜起來

### INNER JOIN（只取有對應到的資料）

```sql
SELECT e.name, d.name AS department
FROM employees e
JOIN departments d ON e.dept_id = d.id;
```

```
結果：
 Alice   │ Engineering
 Bob     │ Engineering
 Carol   │ Marketing
 David   │ Marketing
```

如果員工的 `dept_id = NULL` → **不會出現**

### LEFT JOIN（保留左邊全部）

```sql
SELECT e.name, d.name AS department
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.id;
```

```
結果：
 Alice   │ Engineering
 Bob     │ Engineering
 Carol   │ Marketing
 David   │ Marketing
 Eve     │ NULL          ← 即使沒部門也會出現
```

### JOIN 的視覺化

```
INNER JOIN                LEFT JOIN
┌─────────┐              ┌─────────┐
│ 共同部分 │              │ 左邊全部 │
│  (交集)  │              │ (含交集) │
└─────────┘              └─────────┘
```

## 子查詢 (Subquery)

把一個查詢結果當成另一個查詢的條件。

```sql
-- 薪水高於平均的員工
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
```

```sql
-- 有員工的部門（EXISTS）
SELECT * FROM departments d
WHERE EXISTS (
    SELECT 1 FROM employees e WHERE e.dept_id = d.id
);
```

## 三種關聯關係

```
一對多 (1:N)         多對多 (M:N)
departments ──→ employees    students ──→ courses
  1 個部門有             1 個學生選
  多個員工               多門課
                          中間表 enrollment

一對一 (1:1)
users ──→ profiles
(少用，通常直接合併)
```

## 小結

| 概念 | 一句話 |
|------|--------|
| **外鍵** | 連結兩個表格的欄位 |
| **JOIN** | 把兩個表格兜起來查 |
| **INNER JOIN** | 只取兩邊都有的資料 |
| **LEFT JOIN** | 左邊資料全部保留 |
| **子查詢** | 查詢裡面再包一層查詢 |
