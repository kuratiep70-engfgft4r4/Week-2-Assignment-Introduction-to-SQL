USE sales;

-- Optional: Create one table to store all 5 assignment queries together
CREATE TABLE IF NOT EXISTS week2_assignment_summary (
    question_number INT PRIMARY KEY,
    question_title VARCHAR(100) NOT NULL,
    target_table VARCHAR(50) NOT NULL,
    sql_query TEXT NOT NULL
);

INSERT INTO week2_assignment_summary (question_number, question_title, target_table, sql_query)
VALUES
    (1, 'Retrieve Payment Information', 'payments', 'SELECT checkNumber, paymentDate, amount FROM payments;'),
    (2, 'Find Orders in Process', 'orders', 'SELECT orderDate, requiredDate, status FROM orders WHERE status = ''In Process'' ORDER BY orderDate DESC;'),
    (3, 'Find Sales Representatives', 'employees', 'SELECT firstName, lastName, email FROM employees WHERE jobTitle = ''Sales Rep'' ORDER BY employeeNumber DESC;'),
    (4, 'Retrieve Office Information', 'offices', 'SELECT * FROM offices;'),
    (5, 'Retrieve the Five Cheapest Products', 'products', 'SELECT productName, quantityInStock FROM products ORDER BY buyPrice ASC LIMIT 5;')
ON DUPLICATE KEY UPDATE
    question_title = VALUES(question_title),
    target_table = VALUES(target_table),
    sql_query = VALUES(sql_query);

-- View the single summary table
SELECT * FROM week2_assignment_summary;

-- Question 1: Retrieve Payment Information
SELECT checkNumber, paymentDate, amount
FROM payments;

-- Question 2: Find Orders in Process
SELECT orderDate, requiredDate, status
FROM orders
WHERE status = 'In Process'
ORDER BY orderDate DESC;

-- Question 3: Find Sales Representatives
SELECT firstName, lastName, email
FROM employees
WHERE jobTitle = 'Sales Rep'
ORDER BY employeeNumber DESC;

-- Question 4: Retrieve Office Information
SELECT *
FROM offices;

-- Question 5: Retrieve the Five Cheapest Products
SELECT productName, quantityInStock
FROM products
ORDER BY buyPrice ASC
LIMIT 5;
