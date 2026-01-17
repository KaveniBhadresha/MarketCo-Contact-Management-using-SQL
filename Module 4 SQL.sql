-- =========================================
-- Module 4: Working with Database using SQL
-- Project: MarketCo Contact Management
-- =========================================

-- Step 0: Create Database
CREATE DATABASE MarketCo;
USE MarketCo;

-- Step 1: Create Company Table
CREATE TABLE Company (
    CompanyID INT PRIMARY KEY,
    CompanyName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10)
);

-- Step 2: Create Contact Table
CREATE TABLE Contact (
    ContactID INT PRIMARY KEY,
    CompanyID INT,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10),
    IsMain BOOLEAN,
    Email VARCHAR(45),
    Phone VARCHAR(12),
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);

-- Step 3: Create Employee Table
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Salary DECIMAL(10,2),
    HireDate DATE,
    JobTitle VARCHAR(25),
    Email VARCHAR(45),
    Phone VARCHAR(12)
);

-- Step 4: Create ContactEmployee Table
CREATE TABLE ContactEmployee (
    ContactEmployeeID INT PRIMARY KEY,
    ContactID INT,
    EmployeeID INT,
    ContactDate DATE,
    Description VARCHAR(100),
    FOREIGN KEY (ContactID) REFERENCES Contact(ContactID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- Step 5: Update Employee Phone Number
UPDATE Employee
SET Phone = '215-555-8800'
WHERE FirstName = 'Lesley'
  AND LastName = 'Bland';

-- Step 6: Update Company Name
UPDATE Company
SET CompanyName = 'Urban Outfitters'
WHERE CompanyName = 'Urban Outfitters, Inc.';

-- Step 7: Delete Contact Event
DELETE FROM ContactEmployee
WHERE ContactEmployeeID = 3;

-- Step 8: Employees Who Contacted Toll Brothers
SELECT DISTINCT e.FirstName, e.LastName
FROM Employee e
JOIN ContactEmployee ce ON e.EmployeeID = ce.EmployeeID
JOIN Contact c ON ce.ContactID = c.ContactID
JOIN Company co ON c.CompanyID = co.CompanyID
WHERE co.CompanyName = 'Toll Brothers';

-- =========================================================
-- Module 4: Theoretical Questions (Q9 – Q12)
-- =========================================================

-- Q9) Explain normalization in the context of databases.
-- Normalization is the process of organizing data in a database
-- to reduce redundancy and dependency. It involves dividing large
-- tables into smaller related tables and using relationships
-- (primary and foreign keys) between them.
-- The main goals of normalization are:
-- 1. Eliminate duplicate data
-- 2. Ensure data integrity
-- 3. Reduce update, insert, and delete anomalies


-- Q10) What does a JOIN in MySQL mean?
-- A JOIN in MySQL is used to combine rows from two or more tables
-- based on a related column between them, usually a primary key
-- and a foreign key. JOIN allows us to retrieve meaningful data
-- that is spread across multiple tables in a relational database.


-- Q11) What do you understand about DDL, DML, and DCL in MySQL?
-- DDL (Data Definition Language): Used to define and manage database
-- structures such as tables and schemas.
-- Examples: CREATE, ALTER, DROP, TRUNCATE
--
-- DML (Data Manipulation Language): Used to manage data stored
-- inside database tables.
-- Examples: INSERT, UPDATE, DELETE, SELECT
--
-- DCL (Data Control Language): Used to control access to data
-- in the database.
-- Examples: GRANT, REVOKE


-- Q12) What is the role of the MySQL JOIN clause, and what are
-- some common types of joins?
-- The JOIN clause is used to retrieve data from multiple tables
-- based on logical relationships between them.
--
-- Common types of JOINs:
-- 1. INNER JOIN – Returns matching records from both tables
-- 2. LEFT JOIN – Returns all records from the left table and
--    matching records from the right table
-- 3. RIGHT JOIN – Returns all records from the right table and
--    matching records from the left table
-- 4. FULL JOIN – Returns all records when there is a match in
--    either table (simulated in MySQL using UNION)

