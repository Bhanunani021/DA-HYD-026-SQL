CREATE DATABASE sql_app_3;

USE sql_app_3;

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(100),
    description VARCHAR(500),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    manufacture_date DATE
);

ALTER TABLE products RENAME COLUMN product_name TO name;
ALTER TABLE products MODIFY COLUMN name VARCHAR(150);
ALTER TABLE products MODIFY COLUMN description VARCHAR(1000);
ALTER TABLE products RENAME COLUMN quantity TO stock_quantity;
ALTER TABLE products ADD COLUMN brand VARCHAR(50);
ALTER TABLE products ADD COLUMN discount_percentage DECIMAL(5,2) FIRST;
ALTER TABLE products ADD COLUMN weight DECIMAL(8,2) AFTER price;
ALTER TABLE products DROP COLUMN manufacture_date;
ALTER TABLE products MODIFY COLUMN price DECIMAL(12,2);

DESCRIBE products;

CREATE TABLE employees (
    employee_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    department VARCHAR(50),
    designation VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

ALTER TABLE employees RENAME COLUMN employee_id TO emp_id;
ALTER TABLE employees RENAME COLUMN first_name TO employee_first_name;
ALTER TABLE employees MODIFY COLUMN employee_first_name VARCHAR(100);
ALTER TABLE employees MODIFY COLUMN phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE AFTER last_name;
ALTER TABLE employees ADD COLUMN city VARCHAR(50) FIRST;
ALTER TABLE employees ADD COLUMN bonus DECIMAL(10,2) AFTER salary;
ALTER TABLE employees DROP COLUMN designation;
ALTER TABLE employees RENAME COLUMN joining_date TO date_of_joining;
DESCRIBE employees;

CREATE TABLE student_marks (
    student_id INT,
    student_name VARCHAR(100),
    course_name VARCHAR(100),
    subject_name VARCHAR(100),
    marks DECIMAL(5,2),
    total_marks DECIMAL(5,2),
    percentage DECIMAL(5,2),
    exam_date DATE
);

ALTER TABLE student_marks RENAME COLUMN student_id TO roll_number;
ALTER TABLE student_marks RENAME COLUMN student_name TO name;
ALTER TABLE student_marks MODIFY COLUMN name VARCHAR(150);
ALTER TABLE student_marks MODIFY COLUMN course_name VARCHAR(150);
ALTER TABLE student_marks ADD COLUMN batch_number INT;
ALTER TABLE student_marks ADD COLUMN college_name VARCHAR(150) FIRST;
ALTER TABLE student_marks ADD COLUMN grade VARCHAR(5) AFTER percentage;
ALTER TABLE student_marks ADD COLUMN result_status VARCHAR(20) AFTER grade;
ALTER TABLE student_marks DROP COLUMN total_marks;
ALTER TABLE student_marks RENAME COLUMN exam_date TO date_of_examination;
DESCRIBE student_marks;

CREATE TABLE bank_accounts (
    account_id INT,
    customer_name VARCHAR(100),
    account_number VARCHAR(30),
    account_type VARCHAR(30),
    branch_name VARCHAR(100),
    balance DECIMAL(12,2),
    opening_date DATE
);

ALTER TABLE bank_accounts RENAME COLUMN account_id TO id;
ALTER TABLE bank_accounts RENAME COLUMN customer_name TO account_holder_name;
ALTER TABLE bank_accounts MODIFY COLUMN account_holder_name VARCHAR(150);
ALTER TABLE bank_accounts MODIFY COLUMN account_number VARCHAR(40);
ALTER TABLE bank_accounts ADD COLUMN ifsc_code VARCHAR(20);
ALTER TABLE bank_accounts ADD COLUMN customer_phone VARCHAR(15) AFTER account_holder_name;
ALTER TABLE bank_accounts ADD COLUMN customer_email VARCHAR(100) FIRST;
ALTER TABLE bank_accounts ADD COLUMN minimum_balance DECIMAL(10,2) AFTER balance;
ALTER TABLE bank_accounts DROP COLUMN branch_name;
ALTER TABLE bank_accounts RENAME COLUMN opening_date TO account_opening_date;
DESCRIBE bank_accounts;

CREATE TABLE properties (
    property_id INT,
    property_name VARCHAR(100),
    property_type VARCHAR(50),
    location VARCHAR(100),
    city VARCHAR(50),
    area DECIMAL(10,2),
    price DECIMAL(12,2),
    listed_date DATE
);

ALTER TABLE properties RENAME COLUMN property_id TO id;
ALTER TABLE properties RENAME COLUMN property_name TO name;
ALTER TABLE properties MODIFY COLUMN name VARCHAR(150);
ALTER TABLE properties MODIFY COLUMN location VARCHAR(150);
ALTER TABLE properties ADD COLUMN owner_name VARCHAR(100);
ALTER TABLE properties ADD COLUMN owner_contact VARCHAR(15) AFTER owner_name;
ALTER TABLE properties ADD COLUMN property_status VARCHAR(30) FIRST;
ALTER TABLE properties ADD COLUMN bedrooms INT AFTER property_type;
ALTER TABLE properties ADD COLUMN bathrooms INT AFTER bedrooms;
ALTER TABLE properties DROP COLUMN listed_date;
ALTER TABLE properties MODIFY COLUMN price DECIMAL(15,2);
DESCRIBE properties;

CREATE TABLE hotel_reservations (
    reservation_id INT,
    guest_name VARCHAR(100),
    phone VARCHAR(15),
    room_number INT,
    room_type VARCHAR(50),
    check_in_date DATE,
    check_out_date DATE,
    total_amount DECIMAL(10,2)
);

ALTER TABLE hotel_reservations RENAME COLUMN reservation_id TO booking_id;
ALTER TABLE hotel_reservations RENAME COLUMN guest_name TO customer_name;
ALTER TABLE hotel_reservations MODIFY COLUMN customer_name VARCHAR(150);
ALTER TABLE hotel_reservations MODIFY COLUMN phone VARCHAR(20);
ALTER TABLE hotel_reservations ADD COLUMN number_of_guests INT;
ALTER TABLE hotel_reservations ADD COLUMN email VARCHAR(100) AFTER customer_name;
ALTER TABLE hotel_reservations ADD COLUMN booking_date DATE FIRST;
ALTER TABLE hotel_reservations ADD COLUMN advance_amount DECIMAL(10,2) AFTER total_amount;
ALTER TABLE hotel_reservations ADD COLUMN payment_status VARCHAR(30) AFTER advance_amount;
ALTER TABLE hotel_reservations DROP COLUMN room_number;
ALTER TABLE hotel_reservations RENAME COLUMN check_in_date TO arrival_date;
DESCRIBE hotel_reservations;


CREATE TABLE vehicle_sales (
    sale_id INT,
    vehicle_name VARCHAR(100),
    brand VARCHAR(50),
    model VARCHAR(50),
    fuel_type VARCHAR(30),
    customer_name VARCHAR(100),
    sale_price DECIMAL(12,2),
    sale_date DATE
);

ALTER TABLE vehicle_sales RENAME COLUMN sale_id TO vehicle_sale_id;
ALTER TABLE vehicle_sales RENAME COLUMN vehicle_name TO name;
ALTER TABLE vehicle_sales MODIFY COLUMN name VARCHAR(150);
ALTER TABLE vehicle_sales MODIFY COLUMN fuel_type VARCHAR(50);
ALTER TABLE vehicle_sales ADD COLUMN registration_number VARCHAR(30);
ALTER TABLE vehicle_sales ADD COLUMN customer_phone VARCHAR(15) AFTER customer_name;
ALTER TABLE vehicle_sales ADD COLUMN vehicle_type VARCHAR(50) FIRST;
ALTER TABLE vehicle_sales ADD COLUMN manufacturing_year INT AFTER model;
ALTER TABLE vehicle_sales ADD COLUMN discount DECIMAL(10,2) AFTER sale_price;
ALTER TABLE vehicle_sales DROP COLUMN brand;
ALTER TABLE vehicle_sales RENAME COLUMN sale_date TO date_of_sale;
DESCRIBE vehicle_sales;


CREATE TABLE medical_appointments (
    appointment_id INT,
    patient_name VARCHAR(100),
    doctor_name VARCHAR(100),
    department VARCHAR(50),
    appointment_date DATE,
    appointment_fee DECIMAL(8,2),
    patient_age INT
);

ALTER TABLE medical_appointments RENAME COLUMN appointment_id TO id;
ALTER TABLE medical_appointments RENAME COLUMN patient_name TO name;
ALTER TABLE medical_appointments MODIFY COLUMN name VARCHAR(150);
ALTER TABLE medical_appointments MODIFY COLUMN department VARCHAR(100);
ALTER TABLE medical_appointments ADD COLUMN patient_phone VARCHAR(15);
ALTER TABLE medical_appointments ADD COLUMN patient_email VARCHAR(100) AFTER name;
ALTER TABLE medical_appointments ADD COLUMN hospital_name VARCHAR(150) FIRST;
ALTER TABLE medical_appointments ADD COLUMN doctor_specialization VARCHAR(100) AFTER doctor_name;
ALTER TABLE medical_appointments ADD COLUMN appointment_status VARCHAR(30) AFTER appointment_date;
ALTER TABLE medical_appointments DROP COLUMN patient_age;
ALTER TABLE medical_appointments MODIFY COLUMN appointment_fee DECIMAL(10,2);
DESCRIBE medical_appointments;

CREATE TABLE training_courses (
    course_id INT,
    course_name VARCHAR(100),
    category VARCHAR(50),
    duration INT,
    course_fee DECIMAL(10,2),
    start_date DATE,
    end_date DATE
);

ALTER TABLE training_courses RENAME COLUMN course_id TO id;
ALTER TABLE training_courses RENAME COLUMN course_name TO name;
ALTER TABLE training_courses MODIFY COLUMN name VARCHAR(150);
ALTER TABLE training_courses MODIFY COLUMN category VARCHAR(100);
ALTER TABLE training_courses ADD COLUMN trainer_name VARCHAR(100);
ALTER TABLE training_courses ADD COLUMN trainer_email VARCHAR(100) AFTER trainer_name;
ALTER TABLE training_courses ADD COLUMN institute_name VARCHAR(150) FIRST;
ALTER TABLE training_courses ADD COLUMN number_of_students INT AFTER duration;
ALTER TABLE training_courses ADD COLUMN discount DECIMAL(8,2) AFTER course_fee;
ALTER TABLE training_courses DROP COLUMN end_date;
ALTER TABLE training_courses RENAME COLUMN start_date TO course_start_date;
DESCRIBE training_courses;

CREATE TABLE orders (
    order_id INT,
    customer_name VARCHAR(100),
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    total_amount DECIMAL(12,2),
    order_date DATE
);

ALTER TABLE orders RENAME COLUMN order_id TO id;
ALTER TABLE orders RENAME COLUMN customer_name TO buyer_name;
ALTER TABLE orders MODIFY COLUMN buyer_name VARCHAR(150);
ALTER TABLE orders MODIFY COLUMN product_name VARCHAR(150);
ALTER TABLE orders ADD COLUMN customer_email VARCHAR(100);
ALTER TABLE orders ADD COLUMN delivery_address VARCHAR(250) AFTER buyer_name;
ALTER TABLE orders ADD COLUMN order_status VARCHAR(30) FIRST;
ALTER TABLE orders ADD COLUMN discount_amount DECIMAL(10,2) AFTER total_amount;
ALTER TABLE orders ADD COLUMN delivery_date DATE AFTER order_date;
ALTER TABLE orders DROP COLUMN unit_price;
ALTER TABLE orders RENAME COLUMN order_date TO date_of_order;
DESCRIBE orders;
