-- Assignment: Joins and Relationships
-- Database: selsedb

-- Question 1: Get employee details with office information using INNER JOIN
-- This query retrieves employee information and ensures they have a valid office assignment
SELECT 
    employees.firstName,    -- Employee's first name
    employees.lastName,     -- Employee's last name
    employees.email,        -- Employee's email address
    employees.officeCode    -- Office code assigned to the employee
FROM 
    employees               -- Primary table: employees
INNER JOIN 
    offices                 -- Joining with offices table
ON 
    employees.officeCode = offices.officeCode;  -- Match on officeCode

-- Question 2: Get product details with product line information using LEFT JOIN
-- This query retrieves all products, including those without a matching product line
SELECT 
    products.productName,    -- Name of the product
    products.productVendor,  -- Vendor who supplies the product
    products.productLine     -- Category line the product belongs to
FROM 
    products                 -- Primary table: products
LEFT JOIN 
    productlines            -- Joining with productlines table
ON 
    products.productLine = productlines.productLine;  -- Match on productLine

-- Question 3: Retrieve order details for first 10 orders using RIGHT JOIN
-- This query ensures we get all orders, matching them with customer information
SELECT 
    orders.orderDate,        -- Date when the order was placed
    orders.shippedDate,      -- Date when the order was shipped
    orders.status,           -- Current status of the order
    orders.customerNumber    -- Customer who placed the order
FROM 
    customers                -- Starting from customers table
RIGHT JOIN 
    orders                   -- Joining with orders table
ON 
    customers.customerNumber = orders.customerNumber  -- Match on customerNumber
LIMIT 10;                   -- Restricting results to first 10 orders
