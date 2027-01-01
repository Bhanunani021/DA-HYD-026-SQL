# Day 03 – SQL ALTER TABLE (Modifying Table Structure)

## Overview
On Day 03 of my SQL learning journey, I practised modifying existing table structures using the `ALTER TABLE` statement in MySQL.

I worked with 10 different tables and performed operations such as renaming columns, changing data types, adding new columns, changing column positions, and dropping columns.

## Concepts Covered

### 1. Rename a Column
Used `RENAME COLUMN` to change an existing column name.

```sql
ALTER TABLE products
RENAME COLUMN product_name TO name;
```

### 2. Modify Column Data Type
Used `MODIFY COLUMN` to change the data type or size of a column.

```sql
ALTER TABLE products
MODIFY COLUMN name VARCHAR(150);
```

### 3. Add a New Column
Used `ADD COLUMN` to add new columns to an existing table.

```sql
ALTER TABLE products
ADD COLUMN brand VARCHAR(50);
```

### 4. Add a Column at a Specific Position
Practised placing new columns at the beginning or after an existing column using `FIRST` and `AFTER`.

```sql
ALTER TABLE products
ADD COLUMN discount_percentage DECIMAL(5,2) FIRST;

ALTER TABLE products
ADD COLUMN weight DECIMAL(8,2) AFTER price;
```

### 5. Drop a Column
Used `DROP COLUMN` to remove an existing column.

```sql
ALTER TABLE products
DROP COLUMN manufacture_date;
```

### 6. View Table Structure
Used `DESCRIBE` to check the updated table structure.

```sql
DESCRIBE products;
```

## Practical Assignment

Applied ALTER TABLE operations to the following 10 tables:

1. Products
2. Employees
3. Student Marks
4. Bank Accounts
5. Properties
6. Hotel Reservations
7. Vehicle Sales
8. Medical Appointments
9. Training Courses
10. Orders

## SQL Commands Practised

- `ALTER TABLE`
- `RENAME COLUMN`
- `MODIFY COLUMN`
- `ADD COLUMN`
- `DROP COLUMN`
- `FIRST`
- `AFTER`
- `DESCRIBE`

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Learning Outcome
Learned how to modify existing database table structures without recreating the tables, including renaming, adding, modifying, repositioning, and removing columns.

## Practice File
`Bhanu-Yaswanth-sql-app-03-solution.sql`

