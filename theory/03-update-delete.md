# 第 3 課：UPDATE & DELETE

## UPDATE — 修改資料

基本語法：

```sql
UPDATE 表名 SET 欄位1 = 新值, 欄位2 = 新值 WHERE 條件;
```

### 千萬記得加 WHERE

```sql
-- 正確：只改 Engineering 部門的薪水
UPDATE employees SET salary = salary * 1.1 WHERE dept_id = 1;

-- 錯誤：沒加 WHERE → 所有人的薪水都變了
UPDATE employees SET salary = salary * 1.1;
```

**沒 WHERE = 整張表全改，沒有回頭路。**

### 多欄位更新

```sql
UPDATE employees
SET salary = 80000, dept_id = 2
WHERE name = 'Alice';
```

### 可以用計算

```sql
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;

UPDATE employees SET salary = ROUND(salary * 1.05, 0);
```

---

## DELETE — 刪除資料

基本語法：

```sql
DELETE FROM 表名 WHERE 條件;
```

### 一樣，記得加 WHERE

```sql
-- 正確：只刪掉 Ivy（沒部門的那個）
DELETE FROM employees WHERE name = 'Ivy';

-- 錯誤：整張表變空
DELETE FROM employees;
```

### 刪除 vs 清空

```sql
DELETE FROM employees;          -- 刪全部，可 ROLLBACK
DELETE FROM employees WHERE 1=1; -- 同上

DROP TABLE employees;            -- 整張表連結構都消失
```

---

## 先確認再修改

**安全三步驟：**

```sql
-- 第 1 步：先用 SELECT 確認會影響哪些行
SELECT * FROM employees WHERE dept_id = 1;

-- 第 2 步：確定無誤再下 UPDATE
UPDATE employees SET salary = salary * 1.1 WHERE dept_id = 1;

-- 第 3 步：檢查結果
SELECT * FROM employees WHERE dept_id = 1;
```

DELETE 比照辦理：

```sql
SELECT * FROM employees WHERE name = 'Ivy';   -- 先看
DELETE FROM employees WHERE name = 'Ivy';      -- 再刪
SELECT * FROM employees WHERE name = 'Ivy';   -- 確認沒了
```

---

## 小結

| 操作 | 語法 | 注意 |
|------|------|------|
| **UPDATE** | `UPDATE 表 SET 欄=值 WHERE 條件` | 沒 WHERE = 全改 |
| **DELETE** | `DELETE FROM 表 WHERE 條件` | 沒 WHERE = 全刪 |
| **安全習慣** | 先 SELECT → 再 UPDATE/DELETE → 再 SELECT 確認 | 永遠不嫌多 |
