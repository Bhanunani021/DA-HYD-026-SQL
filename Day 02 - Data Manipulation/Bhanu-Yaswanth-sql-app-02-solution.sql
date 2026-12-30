CREATE DATABASE sql_app_2;
USE sql_app_2;

SET SQL_SAFE_UPDATES = 0;

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    brand VARCHAR(60),
    unit_price DECIMAL(10,2),
    discount_percentage DECIMAL(5,2),
    stock_quantity INT,
    manufacturing_date DATE,
    expiry_date DATE
);

DESCRIBE products;

SHOW CREATE TABLE products;

INSERT INTO products (
    product_id, product_name, category, sub_category, brand, 
    unit_price, discount_percentage, stock_quantity, manufacturing_date, expiry_date
) VALUES (
    101, 'Laptop', 'Electronics', 'Computers', 'Dell', 
    55000.00, 5.00, 25, '2026-01-10', NULL
);

INSERT INTO products (
    product_id, product_name, category, sub_category, brand, 
    unit_price, discount_percentage, stock_quantity, manufacturing_date, expiry_date
) VALUES 
    (102, 'Wireless Mouse', 'Electronics', 'Accessories', 'Logitech', 1200.00, 10.00, 150, '2026-02-15', NULL),
    (103, 'Office Chair', 'Furniture', 'Chairs', 'GreenSoul', 8500.00, 8.50, 40, '2026-03-05', NULL);

INSERT INTO products (
    product_id, product_name, category, sub_category, brand, 
    unit_price, discount_percentage, stock_quantity, manufacturing_date, expiry_date
) VALUES (
    104, 'Notebook', 'Stationery', 'Paper Products', 'Classmate', 
    75.50, 0.00, 500, '2026-04-01', NULL
);

INSERT INTO products (
    product_id, product_name, category, sub_category, brand, 
    unit_price, discount_percentage, stock_quantity, manufacturing_date, expiry_date
) VALUES (
    105, 'Printer', 'Electronics', 'Printers', 'HP', 
    14500.00, 7.25, 18, '2026-05-20', NULL
);

INSERT INTO products (
    product_id, product_name, category, sub_category, brand, 
    unit_price, discount_percentage, stock_quantity, manufacturing_date, expiry_date
) VALUES (
    106, 'Coffee Beans', 'Groceries', 'Beverages', 'Bru', 
    450.00, 5.00, 60, '2026-06-01', '2027-06-01'
);

SELECT * FROM products;

UPDATE products
SET unit_price = 58000.00
WHERE product_id = 101;

UPDATE products
SET discount_percentage = 15.00
WHERE product_id = 102;

UPDATE products
SET stock_quantity = stock_quantity + 10
WHERE category = 'Electronics';

UPDATE products
SET unit_price = unit_price * 0.95
WHERE category = 'Stationery';

UPDATE products
SET brand = 'Canon'
WHERE product_id = 105;

UPDATE products
SET stock_quantity = 0
WHERE product_id = 103;

UPDATE products
SET unit_price = unit_price + 50.00
WHERE unit_price < 1000.00;

SELECT * FROM products;

SELECT * FROM products WHERE product_id = 104;
DELETE FROM products WHERE product_id = 104;

INSERT INTO products (
    product_id, product_name, category, sub_category, brand, 
    unit_price, discount_percentage, stock_quantity, manufacturing_date, expiry_date
) VALUES (
    199, 'Temp Item', 'Test', 'Sample', 'Generic', 
    100.00, 0.00, 1, '2026-06-15', NULL
);
SELECT * FROM products WHERE product_id = 199;
DELETE FROM products WHERE product_id = 199;

SELECT * FROM products WHERE category = 'Furniture';
DELETE FROM products WHERE category = 'Furniture';

SELECT * FROM products WHERE stock_quantity = 0;
DELETE FROM products WHERE stock_quantity = 0;

SELECT * FROM products WHERE manufacturing_date < '2026-02-01';
DELETE FROM products WHERE manufacturing_date < '2026-02-01';

SELECT * FROM products;


CREATE TABLE employees (
    employee_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(120),
    phone VARCHAR(15),
    department VARCHAR(50),
    designation VARCHAR(60),
    salary DECIMAL(10,2),
    bonus_percentage DECIMAL(5,2),
    joining_date DATE,
    date_of_birth DATE
);

DESCRIBE employees;

SHOW CREATE TABLE employees;

INSERT INTO employees (
    employee_id, first_name, last_name, email, phone, 
    department, designation, salary, bonus_percentage, joining_date, date_of_birth
) VALUES (
    1001, 'Arjun', 'Reddy', 'arjun@example.test', '9876501001', 
    'IT', 'Java Developer', 45000.00, 10.00, '2022-06-15', '1998-04-12'
);

INSERT INTO employees (
    employee_id, first_name, last_name, email, phone, 
    department, designation, salary, bonus_percentage, joining_date, date_of_birth
) VALUES 
    (1002, 'Priya', 'Sharma', 'priya@example.test', '9876501002', 'HR', 'HR Executive', 35000.00, 5.00, '2023-01-10', '1999-08-20'),
    (1003, 'Kiran', 'Kumar', 'kiran@example.test', '9876501003', 'Finance', 'Accountant', 40000.00, 7.50, '2021-09-05', '1997-11-18');

INSERT INTO employees (
    employee_id, first_name, last_name, email, phone, 
    department, designation, salary, bonus_percentage, joining_date, date_of_birth
) VALUES (
    1004, 'Sneha', 'Rao', 'sneha@example.test', '9876501004', 
    'IT', 'QA Engineer', 42000.00, 8.00, '2024-03-12', '2000-02-25'
);

INSERT INTO employees (
    employee_id, first_name, last_name, email, phone, 
    department, designation, salary, bonus_percentage, joining_date, date_of_birth
) VALUES (
    1005, 'Rahul', 'Verma', 'rahul@example.test', '9876501005', 
    'Sales', 'Sales Executive', 30000.00, 12.50, '2025-07-01', '2001-06-30'
);

INSERT INTO employees (
    employee_id, first_name, last_name, email, phone, 
    department, designation, salary, bonus_percentage, joining_date, date_of_birth
) VALUES (
    1006, 'Ananya', 'Nair', 'ananya@example.test', '9876501006', 
    'IT', 'Data Analyst', 48500.75, 9.50, '2024-08-15', '1999-12-05'
);

SELECT * FROM employees;

UPDATE employees
SET salary = 50000.00
WHERE employee_id = 1001;

UPDATE employees
SET designation = 'Senior QA Engineer'
WHERE employee_id = 1004;

UPDATE employees
SET salary = salary * 1.10
WHERE department = 'IT';

UPDATE employees
SET department = 'Marketing'
WHERE employee_id = 1005;

UPDATE employees
SET bonus_percentage = bonus_percentage + 2.00
WHERE salary > 40000.00;

UPDATE employees
SET joining_date = '2022-12-15'
WHERE employee_id = 1002;

UPDATE employees
SET salary = salary + 2500.00
WHERE joining_date < '2023-01-01';

SELECT * FROM employees;

SELECT * FROM employees WHERE employee_id = 1005;
DELETE FROM employees WHERE employee_id = 1005;

INSERT INTO employees (
    employee_id, first_name, last_name, email, phone, 
    department, designation, salary, bonus_percentage, joining_date, date_of_birth
) VALUES (
    1099, 'Temp', 'User', 'temp@example.test', '9876501099', 
    'Admin', 'Intern', 15000.00, 0.00, '2026-01-01', '2002-01-01'
);
SELECT * FROM employees WHERE employee_id = 1099;
DELETE FROM employees WHERE employee_id = 1099;

SELECT * FROM employees WHERE department = 'HR';
DELETE FROM employees WHERE department = 'HR';

SELECT * FROM employees WHERE salary < 35000.00;
DELETE FROM employees WHERE salary < 35000.00;

SELECT * FROM employees WHERE joining_date < '2022-01-01';
DELETE FROM employees WHERE joining_date < '2022-01-01';

SELECT * FROM employees;


CREATE TABLE student_marks (
    student_id INT,
    student_name VARCHAR(100),
    course_name VARCHAR(100),
    subject_name VARCHAR(60),
    semester INT,
    internal_marks DECIMAL(5,2),
    external_marks DECIMAL(5,2),
    total_marks DECIMAL(6,2),
    percentage DECIMAL(5,2),
    exam_date DATE
);

DESCRIBE student_marks;

SHOW CREATE TABLE student_marks;

INSERT INTO student_marks (
    student_id, student_name, course_name, subject_name, semester, 
    internal_marks, external_marks, total_marks, percentage, exam_date
) VALUES (
    201, 'Ananya', 'BCA', 'Java', 3, 
    24.50, 65.00, 89.50, 89.50, '2026-04-10'
);

INSERT INTO student_marks (
    student_id, student_name, course_name, subject_name, semester, 
    internal_marks, external_marks, total_marks, percentage, exam_date
) VALUES 
    (202, 'Varun', 'BCA', 'MySQL', 3, 22.00, 68.50, 90.50, 90.50, '2026-04-12'),
    (203, 'Divya', 'BSc Computer Science', 'Python', 4, 20.50, 60.00, 80.50, 80.50, '2026-04-15');

INSERT INTO student_marks (
    student_id, student_name, course_name, subject_name, semester, 
    internal_marks, external_marks, total_marks, percentage, exam_date
) VALUES (
    204, 'Naveen', 'BCA', 'Web Technology', 3, 
    18.00, 55.50, 73.50, 73.50, '2026-04-18'
);

INSERT INTO student_marks (
    student_id, student_name, course_name, subject_name, semester, 
    internal_marks, external_marks, total_marks, percentage, exam_date
) VALUES (
    205, 'Pooja', 'BSc Computer Science', 'Database Systems', 4, 
    25.00, 70.00, 95.00, 95.00, '2026-04-20'
);

INSERT INTO student_marks (
    student_id, student_name, course_name, subject_name, semester, 
    internal_marks, external_marks, total_marks, percentage, exam_date
) VALUES (
    206, 'Rohan', 'BCA', 'Data Structures', 3, 
    21.75, 62.25, 84.00, 84.00, '2026-04-22'
);

SELECT * FROM student_marks;

UPDATE student_marks
SET internal_marks = 27.00
WHERE student_id = 201;

UPDATE student_marks
SET external_marks = 72.50
WHERE student_id = 202;

UPDATE student_marks
SET total_marks = internal_marks + external_marks
WHERE student_id = 201;

UPDATE student_marks
SET internal_marks = internal_marks + 2.00
WHERE semester = 3;

UPDATE student_marks
SET subject_name = 'Frontend Development'
WHERE student_id = 204;

UPDATE student_marks
SET exam_date = '2026-04-25'
WHERE student_id = 205;

UPDATE student_marks
SET percentage = 95.00
WHERE percentage > 85.00;

SELECT * FROM student_marks;

SELECT * FROM student_marks WHERE student_id = 204;
DELETE FROM student_marks WHERE student_id = 204;

INSERT INTO student_marks (
    student_id, student_name, course_name, subject_name, semester, 
    internal_marks, external_marks, total_marks, percentage, exam_date
) VALUES (
    299, 'Temp Student', 'BCA', 'Testing', 1, 
    10.00, 30.00, 40.00, 40.00, '2026-04-28'
);
SELECT * FROM student_marks WHERE student_id = 299;
DELETE FROM student_marks WHERE student_id = 299;

SELECT * FROM student_marks WHERE semester = 4;
DELETE FROM student_marks WHERE semester = 4;

SELECT * FROM student_marks WHERE percentage < 75.00;
DELETE FROM student_marks WHERE percentage < 75.00;

SELECT * FROM student_marks WHERE subject_name = 'MySQL';
DELETE FROM student_marks WHERE subject_name = 'MySQL';

SELECT * FROM student_marks;


CREATE TABLE bank_accounts (
    account_id INT,
    account_number VARCHAR(20),
    customer_name VARCHAR(100),
    account_type VARCHAR(30),
    branch_name VARCHAR(100),
    ifsc_code VARCHAR(15),
    initial_deposit DECIMAL(12,2),
    current_balance DECIMAL(12,2),
    interest_rate DECIMAL(5,2),
    opening_date DATE
);

DESCRIBE bank_accounts;

SHOW CREATE TABLE bank_accounts;

INSERT INTO bank_accounts (
    account_id, account_number, customer_name, account_type, branch_name, 
    ifsc_code, initial_deposit, current_balance, interest_rate, opening_date
) VALUES (
    301, '100000123456', 'Ramesh Kumar', 'SAVINGS', 'Kukatpally', 
    'BANK0001001', 10000.00, 25000.50, 3.50, '2022-01-15'
);

INSERT INTO bank_accounts (
    account_id, account_number, customer_name, account_type, branch_name, 
    ifsc_code, initial_deposit, current_balance, interest_rate, opening_date
) VALUES 
    (302, '100000123457', 'Sita Rao', 'CURRENT', 'Ameerpet', 'BANK0001002', 50000.00, 75000.00, 0.00, '2021-06-20'),
    (303, '100000123458', 'Mohan Das', 'SAVINGS', 'Madhapur', 'BANK0001003', 15000.00, 18500.75, 3.50, '2023-03-10');

INSERT INTO bank_accounts (
    account_id, account_number, customer_name, account_type, branch_name, 
    ifsc_code, initial_deposit, current_balance, interest_rate, opening_date
) VALUES (
    304, '100000123459', 'Lakshmi Devi', 'FIXED_DEPOSIT', 'Gachibowli', 
    'BANK0001004', 100000.00, 108500.00, 6.75, '2024-02-01'
);

INSERT INTO bank_accounts (
    account_id, account_number, customer_name, account_type, branch_name, 
    ifsc_code, initial_deposit, current_balance, interest_rate, opening_date
) VALUES (
    305, '100000123460', 'Ajay Singh', 'SAVINGS', 'Miyapur', 
    'BANK0001005', 20000.00, 22500.25, 3.50, '2025-08-12'
);

INSERT INTO bank_accounts (
    account_id, account_number, customer_name, account_type, branch_name, 
    ifsc_code, initial_deposit, current_balance, interest_rate, opening_date
) VALUES (
    306, '100000123461', 'Kavitha Reddy', 'SAVINGS', 'Kondapur', 
    'BANK0001006', 12500.75, 34000.00, 3.50, '2025-11-20'
);

SELECT * FROM bank_accounts;

UPDATE bank_accounts
SET current_balance = 30000.00
WHERE account_id = 301;

UPDATE bank_accounts
SET current_balance = current_balance + 5000.00
WHERE account_id = 302;

UPDATE bank_accounts
SET interest_rate = 4.00
WHERE account_type = 'SAVINGS';

UPDATE bank_accounts
SET branch_name = 'Begumpet'
WHERE account_id = 303;

UPDATE bank_accounts
SET current_balance = current_balance + 1000.00
WHERE opening_date < '2023-01-01';

UPDATE bank_accounts
SET account_type = 'CURRENT'
WHERE account_id = 305;

UPDATE bank_accounts
SET current_balance = current_balance - 2500.00
WHERE account_id = 304;

SELECT * FROM bank_accounts;

SELECT * FROM bank_accounts WHERE account_id = 305;
DELETE FROM bank_accounts WHERE account_id = 305;

INSERT INTO bank_accounts (
    account_id, account_number, customer_name, account_type, branch_name, 
    ifsc_code, initial_deposit, current_balance, interest_rate, opening_date
) VALUES (
    399, '100000123499', 'Temp Customer', 'SAVINGS', 'Secunderabad', 
    'BANK0001099', 1000.00, 1000.00, 3.50, '2026-01-10'
);
SELECT * FROM bank_accounts WHERE account_id = 399;
DELETE FROM bank_accounts WHERE account_id = 399;

SELECT * FROM bank_accounts WHERE account_type = 'CURRENT';
DELETE FROM bank_accounts WHERE account_type = 'CURRENT';

SELECT * FROM bank_accounts WHERE current_balance < 20000.00;
DELETE FROM bank_accounts WHERE current_balance < 20000.00;

SELECT * FROM bank_accounts WHERE opening_date < '2022-01-01';
DELETE FROM bank_accounts WHERE opening_date < '2022-01-01';

SELECT * FROM bank_accounts;


DROP TABLE IF EXISTS properties;

CREATE TABLE properties (
    property_id INT,
    property_name VARCHAR(100),
    property_type VARCHAR(40),
    location VARCHAR(100),
    city VARCHAR(60),
    area_sqft DECIMAL(10,2),
    price DECIMAL(14,2),
    monthly_rent DECIMAL(10,2),
    bedrooms INT,
    available_from DATE
);

DESCRIBE properties;

SHOW CREATE TABLE properties;

INSERT INTO properties (
    property_id, property_name, property_type, location, city, 
    area_sqft, price, monthly_rent, bedrooms, available_from
) VALUES (
    401, 'Green Residency', 'APARTMENT', 'Kukatpally', 'Hyderabad', 
    1250.50, 6500000.00, 22000.00, 2, '2026-01-15'
);

INSERT INTO properties (
    property_id, property_name, property_type, location, city, 
    area_sqft, price, monthly_rent, bedrooms, available_from
) VALUES 
    (402, 'Sunrise Villa', 'VILLA', 'Kondapur', 'Hyderabad', 2400.00, 12500000.00, 45000.00, 4, '2026-02-01'),
    (403, 'City Heights', 'APARTMENT', 'HSR Layout', 'Bengaluru', 1450.75, 8500000.00, 28000.00, 3, '2026-03-10');

INSERT INTO properties (
    property_id, property_name, property_type, location, city, 
    area_sqft, price, monthly_rent, bedrooms, available_from
) VALUES (
    404, 'Business Square', 'COMMERCIAL', 'Banjara Hills', 'Hyderabad', 
    3200.00, 18000000.00, 75000.00, 0, '2026-04-01'
);

INSERT INTO properties (
    property_id, property_name, property_type, location, city, 
    area_sqft, price, monthly_rent, bedrooms, available_from
) VALUES (
    405, 'Lake View Homes', 'APARTMENT', 'Whitefield', 'Bengaluru', 
    1100.00, 5800000.00, 18000.00, 2, '2026-05-15'
);

INSERT INTO properties (
    property_id, property_name, property_type, location, city, 
    area_sqft, price, monthly_rent, bedrooms, available_from
) VALUES (
    406, 'Metro Enclave', 'APARTMENT', 'Miyapur', 'Hyderabad', 
    1375.25, 7200000.00, 24000.00, 3, '2026-06-15'
);

SELECT * FROM properties;

UPDATE properties
SET price = 6800000.00
WHERE property_id = 401;

UPDATE properties
SET monthly_rent = 48000.00
WHERE property_id = 402;

UPDATE properties
SET price = price * 1.05
WHERE property_type = 'APARTMENT';

UPDATE properties
SET location = 'Electronic City'
WHERE property_id = 403;

UPDATE properties
SET monthly_rent = monthly_rent * 1.10
WHERE city = 'Hyderabad';

UPDATE properties
SET available_from = '2026-06-01'
WHERE property_id = 405;

UPDATE properties
SET price = price - 500000.00
WHERE price > 10000000.00;

SELECT * FROM properties;

SELECT * FROM properties WHERE property_id = 404;
DELETE FROM properties WHERE property_id = 404;

INSERT INTO properties (
    property_id, property_name, property_type, location, city, 
    area_sqft, price, monthly_rent, bedrooms, available_from
) VALUES (
    499, 'Temp Plot', 'APARTMENT', 'Uppal', 'Hyderabad', 
    1000.00, 4500000.00, 15000.00, 2, '2026-07-01'
);
SELECT * FROM properties WHERE property_id = 499;
DELETE FROM properties WHERE property_id = 499;

SELECT * FROM properties WHERE city = 'Bengaluru';
DELETE FROM properties WHERE city = 'Bengaluru';

SELECT * FROM properties WHERE property_type = 'APARTMENT' AND area_sqft < 1200.00;
DELETE FROM properties WHERE property_type = 'APARTMENT' AND area_sqft < 1200.00;

SELECT * FROM properties WHERE available_from < '2026-03-01';
DELETE FROM properties WHERE available_from < '2026-03-01';

SELECT * FROM properties;


CREATE TABLE hotel_reservations (
    reservation_id INT,
    guest_name VARCHAR(100),
    guest_email VARCHAR(120),
    phone_number VARCHAR(15),
    room_type VARCHAR(40),
    room_number INT,
    number_of_guests INT,
    price_per_night DECIMAL(10,2),
    total_amount DECIMAL(12,2),
    check_in_date DATE,
    check_out_date DATE
);

DESCRIBE hotel_reservations;

SHOW CREATE TABLE hotel_reservations;

INSERT INTO hotel_reservations (
    reservation_id, guest_name, guest_email, phone_number, room_type, 
    room_number, number_of_guests, price_per_night, total_amount, check_in_date, check_out_date
) VALUES (
    501, 'Anil Kumar', 'anil@example.test', '9876502001', 'DELUXE', 
    101, 2, 3500.00, 7000.00, '2026-10-01', '2026-10-03'
);

INSERT INTO hotel_reservations (
    reservation_id, guest_name, guest_email, phone_number, room_type, 
    room_number, number_of_guests, price_per_night, total_amount, check_in_date, check_out_date
) VALUES 
    (502, 'Neha Sharma', 'neha@example.test', '9876502002', 'STANDARD', 102, 1, 2200.00, 4400.00, '2026-10-05', '2026-10-07'),
    (503, 'Rahul Reddy', 'rahul@example.test', '9876502003', 'SUITE', 201, 3, 6500.00, 19500.00, '2026-10-10', '2026-10-13');

INSERT INTO hotel_reservations (
    reservation_id, guest_name, guest_email, phone_number, room_type, 
    room_number, number_of_guests, price_per_night, total_amount, check_in_date, check_out_date
) VALUES (
    504, 'Meera Nair', 'meera@example.test', '9876502004', 'DELUXE', 
    103, 2, 3500.00, 10500.00, '2026-10-15', '2026-10-18'
);

INSERT INTO hotel_reservations (
    reservation_id, guest_name, guest_email, phone_number, room_type, 
    room_number, number_of_guests, price_per_night, total_amount, check_in_date, check_out_date
) VALUES (
    505, 'Karthik Rao', 'karthik@example.test', '9876502005', 'STANDARD', 
    104, 2, 2200.00, 6600.00, '2026-10-20', '2026-10-23'
);

INSERT INTO hotel_reservations (
    reservation_id, guest_name, guest_email, phone_number, room_type, 
    room_number, number_of_guests, price_per_night, total_amount, check_in_date, check_out_date
) VALUES (
    506, 'Divya Menon', 'divya@example.test', '9876502006', 'EXECUTIVE', 
    301, 2, 5000.00, 10000.00, '2026-10-25', '2026-10-27'
);

SELECT * FROM hotel_reservations;

UPDATE hotel_reservations
SET room_number = 105
WHERE reservation_id = 501;

UPDATE hotel_reservations
SET room_type = 'DELUXE'
WHERE reservation_id = 502;

UPDATE hotel_reservations
SET price_per_night = price_per_night + 500.00
WHERE room_type = 'DELUXE';

UPDATE hotel_reservations
SET check_in_date = '2026-10-12'
WHERE reservation_id = 503;

UPDATE hotel_reservations
SET check_out_date = '2026-10-20'
WHERE reservation_id = 504;

UPDATE hotel_reservations
SET number_of_guests = 3
WHERE reservation_id = 505;

UPDATE hotel_reservations
SET total_amount = total_amount + 1000.00
WHERE check_in_date >= '2026-10-15';

SELECT * FROM hotel_reservations;

SELECT * FROM hotel_reservations WHERE reservation_id = 505;
DELETE FROM hotel_reservations WHERE reservation_id = 505;

INSERT INTO hotel_reservations (
    reservation_id, guest_name, guest_email, phone_number, room_type, 
    room_number, number_of_guests, price_per_night, total_amount, check_in_date, check_out_date
) VALUES (
    599, 'Temp Guest', 'temp@example.test', '9876502099', 'STANDARD', 
    109, 1, 2000.00, 2000.00, '2026-10-28', '2026-10-29'
);
SELECT * FROM hotel_reservations WHERE reservation_id = 599;
DELETE FROM hotel_reservations WHERE reservation_id = 599;

SELECT * FROM hotel_reservations WHERE room_type = 'STANDARD';
DELETE FROM hotel_reservations WHERE room_type = 'STANDARD';

SELECT * FROM hotel_reservations WHERE check_in_date < '2026-10-05';
DELETE FROM hotel_reservations WHERE check_in_date < '2026-10-05';

SELECT * FROM hotel_reservations WHERE total_amount < 5000.00;
DELETE FROM hotel_reservations WHERE total_amount < 5000.00;

SELECT * FROM hotel_reservations;


CREATE TABLE vehicle_sales (
    sale_id INT,
    vehicle_number VARCHAR(20),
    manufacturer VARCHAR(60),
    model_name VARCHAR(80),
    vehicle_type VARCHAR(40),
    customer_name VARCHAR(100),
    ex_showroom_price DECIMAL(12,2),
    discount_amount DECIMAL(10,2),
    final_price DECIMAL(12,2),
    manufacturing_year INT,
    sale_date DATE
);

DESCRIBE vehicle_sales;

SHOW CREATE TABLE vehicle_sales;

INSERT INTO vehicle_sales (
    sale_id, vehicle_number, manufacturer, model_name, vehicle_type, 
    customer_name, ex_showroom_price, discount_amount, final_price, manufacturing_year, sale_date
) VALUES (
    601, 'TS09AB1234', 'Hyundai', 'Creta', 'SUV', 
    'Suresh Kumar', 1500000.00, 50000.00, 1450000.00, 2026, '2026-06-10'
);

INSERT INTO vehicle_sales (
    sale_id, vehicle_number, manufacturer, model_name, vehicle_type, 
    customer_name, ex_showroom_price, discount_amount, final_price, manufacturing_year, sale_date
) VALUES 
    (602, 'TS09CD5678', 'Maruti', 'Baleno', 'HATCHBACK', 'Priya Rao', 850000.00, 25000.00, 825000.00, 2026, '2026-06-15'),
    (603, 'TS10EF9012', 'Tata', 'Nexon', 'SUV', 'Arjun Reddy', 1200000.00, 40000.00, 1160000.00, 2025, '2026-07-01');

INSERT INTO vehicle_sales (
    sale_id, vehicle_number, manufacturer, model_name, vehicle_type, 
    customer_name, ex_showroom_price, discount_amount, final_price, manufacturing_year, sale_date
) VALUES (
    604, 'KA03GH3456', 'Honda', 'City', 'SEDAN', 
    'Neha Sharma', 1400000.00, 60000.00, 1340000.00, 2026, '2026-07-12'
);

INSERT INTO vehicle_sales (
    sale_id, vehicle_number, manufacturer, model_name, vehicle_type, 
    customer_name, ex_showroom_price, discount_amount, final_price, manufacturing_year, sale_date
) VALUES (
    605, 'AP09JK7890', 'Royal Enfield', 'Classic 350', 'MOTORCYCLE', 
    'Rahul Das', 220000.00, 5000.00, 215000.00, 2025, '2026-08-05'
);

INSERT INTO vehicle_sales (
    sale_id, vehicle_number, manufacturer, model_name, vehicle_type, 
    customer_name, ex_showroom_price, discount_amount, final_price, manufacturing_year, sale_date
) VALUES (
    606, 'TS08LM4321', 'Kia', 'Seltos', 'SUV', 
    'Vikramaditya', 1650000.00, 35000.50, 1614999.50, 2026, '2026-08-20'
);

SELECT * FROM vehicle_sales;

UPDATE vehicle_sales
SET customer_name = 'Suresh Reddy'
WHERE sale_id = 601;

UPDATE vehicle_sales
SET discount_amount = 35000.00
WHERE sale_id = 602;

UPDATE vehicle_sales
SET ex_showroom_price = ex_showroom_price * 1.05
WHERE vehicle_type = 'SUV';

UPDATE vehicle_sales
SET manufacturer = 'Toyota'
WHERE sale_id = 604;

UPDATE vehicle_sales
SET sale_date = '2026-08-10'
WHERE sale_id = 605;

UPDATE vehicle_sales
SET final_price = final_price - 10000.00
WHERE manufacturing_year < 2026;

UPDATE vehicle_sales
SET vehicle_type = 'SEDAN'
WHERE sale_id = 602;

SELECT * FROM vehicle_sales;

SELECT * FROM vehicle_sales WHERE sale_id = 605;
DELETE FROM vehicle_sales WHERE sale_id = 605;

INSERT INTO vehicle_sales (
    sale_id, vehicle_number, manufacturer, model_name, vehicle_type, 
    customer_name, ex_showroom_price, discount_amount, final_price, manufacturing_year, sale_date
) VALUES (
    699, 'TS00XX0000', 'Hero', 'Splendor', 'MOTORCYCLE', 
    'Temp Buyer', 85000.00, 2000.00, 83000.00, 2026, '2026-08-25'
);
SELECT * FROM vehicle_sales WHERE sale_id = 699;
DELETE FROM vehicle_sales WHERE sale_id = 699;

SELECT * FROM vehicle_sales WHERE vehicle_type = 'SUV';
DELETE FROM vehicle_sales WHERE vehicle_type = 'SUV';

SELECT * FROM vehicle_sales WHERE final_price < 250000.00;
DELETE FROM vehicle_sales WHERE final_price < 250000.00;

SELECT * FROM vehicle_sales WHERE sale_date < '2026-07-01';
DELETE FROM vehicle_sales WHERE sale_date < '2026-07-01';

SELECT * FROM vehicle_sales;


CREATE TABLE medical_appointments (
    appointment_id INT,
    patient_name VARCHAR(100),
    patient_age INT,
    gender VARCHAR(15),
    doctor_name VARCHAR(100),
    specialization VARCHAR(80),
    appointment_type VARCHAR(40),
    consultation_fee DECIMAL(8,2),
    medicine_charges DECIMAL(8,2),
    appointment_date DATE,
    next_visit_date DATE
);

DESCRIBE medical_appointments;

SHOW CREATE TABLE medical_appointments;

INSERT INTO medical_appointments (
    appointment_id, patient_name, patient_age, gender, doctor_name, 
    specialization, appointment_type, consultation_fee, medicine_charges, appointment_date, next_visit_date
) VALUES (
    701, 'Ramesh', 35, 'Male', 'Dr. Anil', 
    'General Medicine', 'REGULAR', 500.00, 250.50, '2026-09-01', '2026-09-15'
);

INSERT INTO medical_appointments (
    appointment_id, patient_name, patient_age, gender, doctor_name, 
    specialization, appointment_type, consultation_fee, medicine_charges, appointment_date, next_visit_date
) VALUES 
    (702, 'Sita', 28, 'Female', 'Dr. Priya', 'Dermatology', 'FOLLOW_UP', 700.00, 450.00, '2026-09-02', NULL),
    (703, 'Kiran', 42, 'Male', 'Dr. Rajesh', 'Cardiology', 'REGULAR', 1200.00, 850.75, '2026-09-03', '2026-09-20');

INSERT INTO medical_appointments (
    appointment_id, patient_name, patient_age, gender, doctor_name, 
    specialization, appointment_type, consultation_fee, medicine_charges, appointment_date, next_visit_date
) VALUES (
    704, 'Meena', 55, 'Female', 'Dr. Lakshmi', 
    'Orthopaedics', 'REGULAR', 900.00, 600.00, '2026-09-05', '2026-09-19'
);

INSERT INTO medical_appointments (
    appointment_id, patient_name, patient_age, gender, doctor_name, 
    specialization, appointment_type, consultation_fee, medicine_charges, appointment_date, next_visit_date
) VALUES (
    705, 'Arjun', 19, 'Male', 'Dr. Anil', 
    'General Medicine', 'FOLLOW_UP', 500.00, 100.00, '2026-09-06', NULL
);

INSERT INTO medical_appointments (
    appointment_id, patient_name, patient_age, gender, doctor_name, 
    specialization, appointment_type, consultation_fee, medicine_charges, appointment_date, next_visit_date
) VALUES (
    706, 'Harsha', 31, 'Male', 'Dr. Kavya', 
    'ENT', 'REGULAR', 650.50, 320.00, '2026-09-08', '2026-09-22'
);

SELECT * FROM medical_appointments;

UPDATE medical_appointments
SET consultation_fee = 600.00
WHERE appointment_id = 701;

UPDATE medical_appointments
SET doctor_name = 'Dr. Ananya'
WHERE appointment_id = 702;

UPDATE medical_appointments
SET consultation_fee = consultation_fee * 1.10
WHERE specialization = 'Cardiology';

UPDATE medical_appointments
SET appointment_type = 'FOLLOW_UP'
WHERE appointment_id = 704;

UPDATE medical_appointments
SET next_visit_date = '2026-09-25'
WHERE appointment_id = 703;

UPDATE medical_appointments
SET medicine_charges = medicine_charges + 50.00;

UPDATE medical_appointments
SET appointment_date = '2026-09-10'
WHERE patient_age > 40;

SELECT * FROM medical_appointments;

SELECT * FROM medical_appointments WHERE appointment_id = 705;
DELETE FROM medical_appointments WHERE appointment_id = 705;

INSERT INTO medical_appointments (
    appointment_id, patient_name, patient_age, gender, doctor_name, 
    specialization, appointment_type, consultation_fee, medicine_charges, appointment_date, next_visit_date
) VALUES (
    799, 'Temp Patient', 25, 'Female', 'Dr. Anil', 
    'General Medicine', 'REGULAR', 400.00, 100.00, '2026-09-12', NULL
);
SELECT * FROM medical_appointments WHERE appointment_id = 799;
DELETE FROM medical_appointments WHERE appointment_id = 799;

SELECT * FROM medical_appointments WHERE specialization = 'Dermatology';
DELETE FROM medical_appointments WHERE specialization = 'Dermatology';

SELECT * FROM medical_appointments WHERE consultation_fee < 600.00;
DELETE FROM medical_appointments WHERE consultation_fee < 600.00;

SELECT * FROM medical_appointments WHERE appointment_date < '2026-09-03';
DELETE FROM medical_appointments WHERE appointment_date < '2026-09-03';

SELECT * FROM medical_appointments;


CREATE TABLE training_courses (
    course_id INT,
    course_name VARCHAR(100),
    course_category VARCHAR(60),
    trainer_name VARCHAR(100),
    training_mode VARCHAR(30),
    duration_days INT,
    course_fee DECIMAL(10,2),
    registration_fee DECIMAL(8,2),
    discount_percentage DECIMAL(5,2),
    start_date DATE,
    end_date DATE
);

DESCRIBE training_courses;

SHOW CREATE TABLE training_courses;

INSERT INTO training_courses (
    course_id, course_name, course_category, trainer_name, training_mode, 
    duration_days, course_fee, registration_fee, discount_percentage, start_date, end_date
) VALUES (
    801, 'Core Java', 'Programming', 'Ravi Kumar', 'CLASSROOM', 
    30, 12000.00, 1000.00, 5.00, '2026-10-01', '2026-10-30'
);

INSERT INTO training_courses (
    course_id, course_name, course_category, trainer_name, training_mode, 
    duration_days, course_fee, registration_fee, discount_percentage, start_date, end_date
) VALUES 
    (802, 'Advanced Java', 'Programming', 'Suresh Rao', 'CLASSROOM', 25, 15000.00, 1500.00, 10.00, '2026-11-01', '2026-11-25'),
    (803, 'MySQL', 'Database', 'Priya Sharma', 'ONLINE', 15, 7500.00, 500.00, 0.00, '2026-10-05', '2026-10-19');

INSERT INTO training_courses (
    course_id, course_name, course_category, trainer_name, training_mode, 
    duration_days, course_fee, registration_fee, discount_percentage, start_date, end_date
) VALUES (
    804, 'Manual Testing', 'Testing', 'Neha Reddy', 'ONLINE', 
    20, 9000.00, 750.00, 7.50, '2026-11-10', '2026-11-29'
);

INSERT INTO training_courses (
    course_id, course_name, course_category, trainer_name, training_mode, 
    duration_days, course_fee, registration_fee, discount_percentage, start_date, end_date
) VALUES (
    805, 'Spring Boot', 'Framework', 'Arjun Das', 'CLASSROOM', 
    20, 14000.00, 1200.00, 8.00, '2026-12-01', '2026-12-20'
);

INSERT INTO training_courses (
    course_id, course_name, course_category, trainer_name, training_mode, 
    duration_days, course_fee, registration_fee, discount_percentage, start_date, end_date
) VALUES (
    806, 'Power BI', 'Analytics', 'Deepak Verma', 'HYBRID', 
    18, 11000.00, 800.00, 5.00, '2026-12-10', '2026-12-27'
);

SELECT * FROM training_courses;

UPDATE training_courses
SET course_fee = 13000.00
WHERE course_id = 801;

UPDATE training_courses
SET trainer_name = 'Ravi Kumar'
WHERE course_id = 802;

UPDATE training_courses
SET course_fee = course_fee * 1.10
WHERE course_category = 'Programming';

UPDATE training_courses
SET training_mode = 'CLASSROOM'
WHERE course_id = 803;

UPDATE training_courses
SET discount_percentage = discount_percentage + 2.00
WHERE course_fee > 10000.00;

UPDATE training_courses
SET start_date = '2026-12-05', end_date = '2026-12-24'
WHERE course_id = 805;

UPDATE training_courses
SET duration_days = duration_days + 5
WHERE training_mode = 'ONLINE';

SELECT * FROM training_courses;

SELECT * FROM training_courses WHERE course_id = 804;
DELETE FROM training_courses WHERE course_id = 804;

INSERT INTO training_courses (
    course_id, course_name, course_category, trainer_name, training_mode, 
    duration_days, course_fee, registration_fee, discount_percentage, start_date, end_date
) VALUES (
    899, 'Temp Course', 'General', 'Guest Trainer', 'ONLINE', 
    5, 3000.00, 200.00, 0.00, '2026-12-28', '2027-01-01'
);
SELECT * FROM training_courses WHERE course_id = 899;
DELETE FROM training_courses WHERE course_id = 899;

SELECT * FROM training_courses WHERE course_category = 'Programming';
DELETE FROM training_courses WHERE course_category = 'Programming';

SELECT * FROM training_courses WHERE course_fee < 8000.00;
DELETE FROM training_courses WHERE course_fee < 8000.00;

SELECT * FROM training_courses WHERE start_date < '2026-10-01';
DELETE FROM training_courses WHERE start_date < '2026-10-01';

SELECT * FROM training_courses;


CREATE TABLE orders (
    order_id INT,
    order_number VARCHAR(20),
    customer_name VARCHAR(100),
    customer_email VARCHAR(120),
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    total_amount DECIMAL(12,2),
    discount_amount DECIMAL(10,2),
    tax_amount DECIMAL(10,2),
    final_amount DECIMAL(12,2),
    order_date DATE
);

DESCRIBE orders;

SHOW CREATE TABLE orders;

INSERT INTO orders (
    order_id, order_number, customer_name, customer_email, product_name, 
    quantity, unit_price, total_amount, discount_amount, tax_amount, final_amount, order_date
) VALUES (
    901, 'ORD-2026-001', 'Arun Kumar', 'arun@example.test', 'Laptop', 
    1, 55000.00, 55000.00, 2000.00, 9540.00, 62540.00, '2026-09-01'
);

INSERT INTO orders (
    order_id, order_number, customer_name, customer_email, product_name, 
    quantity, unit_price, total_amount, discount_amount, tax_amount, final_amount, order_date
) VALUES 
    (902, 'ORD-2026-002', 'Priya Rao', 'priya@example.test', 'Wireless Mouse', 2, 1200.00, 2400.00, 100.00, 414.00, 2714.00, '2026-09-02'),
    (903, 'ORD-2026-003', 'Kiran Das', 'kiran@example.test', 'Office Chair', 1, 8500.00, 8500.00, 500.00, 1440.00, 9440.00, '2026-09-03');

INSERT INTO orders (
    order_id, order_number, customer_name, customer_email, product_name, 
    quantity, unit_price, total_amount, discount_amount, tax_amount, final_amount, order_date
) VALUES (
    904, 'ORD-2026-004', 'Meena Sharma', 'meena@example.test', 'Printer', 
    2, 14500.00, 29000.00, 1000.00, 5040.00, 33040.00, '2026-09-05'
);

INSERT INTO orders (
    order_id, order_number, customer_name, customer_email, product_name, 
    quantity, unit_price, total_amount, discount_amount, tax_amount, final_amount, order_date
) VALUES (
    905, 'ORD-2026-005', 'Rahul Verma', 'rahul@example.test', 'Notebook', 
    10, 75.50, 755.00, 25.00, 131.40, 861.40, '2026-09-06'
);

INSERT INTO orders (
    order_id, order_number, customer_name, customer_email, product_name, 
    quantity, unit_price, total_amount, discount_amount, tax_amount, final_amount, order_date
) VALUES (
    906, 'ORD-2026-006', 'Swathi Nair', 'swathi@example.test', 'Desk Lamp', 
    2, 1250.75, 2501.50, 150.00, 423.27, 2774.77, '2026-09-08'
);

SELECT * FROM orders;

UPDATE orders
SET customer_name = 'Arun Reddy'
WHERE order_id = 901;

UPDATE orders
SET quantity = 3
WHERE order_id = 902;

UPDATE orders
SET unit_price = unit_price * 1.05
WHERE product_name = 'Laptop';

UPDATE orders
SET product_name = 'Ergonomic Office Chair'
WHERE order_id = 903;

UPDATE orders
SET discount_amount = discount_amount + 500.00
WHERE total_amount > 10000.00;

UPDATE orders
SET order_date = '2026-09-10'
WHERE order_id = 905;

UPDATE orders
SET tax_amount = tax_amount + 100.00
WHERE order_date >= '2026-09-05';

SELECT * FROM orders;

SELECT * FROM orders WHERE order_id = 905;
DELETE FROM orders WHERE order_id = 905;

INSERT INTO orders (
    order_id, order_number, customer_name, customer_email, product_name, 
    quantity, unit_price, total_amount, discount_amount, tax_amount, final_amount, order_date
) VALUES (
    999, 'ORD-2026-999', 'Temp Buyer', 'temp@example.test', 'USB Cable', 
    1, 200.00, 200.00, 0.00, 36.00, 236.00, '2026-09-12'
);
SELECT * FROM orders WHERE order_id = 999;
DELETE FROM orders WHERE order_id = 999;

SELECT * FROM orders WHERE product_name = 'Wireless Mouse';
DELETE FROM orders WHERE product_name = 'Wireless Mouse';

SELECT * FROM orders WHERE final_amount < 5000.00;
DELETE FROM orders WHERE final_amount < 5000.00;

SELECT * FROM orders WHERE order_date < '2026-09-03';
DELETE FROM orders WHERE order_date < '2026-09-03';

SELECT * FROM orders;
