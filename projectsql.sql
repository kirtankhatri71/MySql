-- Introduction to SQL and Advanced
-- Functions | Assignment

-- 1.  Explain the fundamental differences between DDL, DML, and DQL
-- commands in SQL. Provide one example for each type of command.

-- - DDL -> Data definition language used to create and change the table

--   For eg., create database pwskills;

-- - DML -> Data manipulation language used to work with data inside the table

--    For eg., update pwskills
--             set id = 12
--             where id = 13;

-- - DQL -> Data query language used to fetch (read) data from the database table

--   Foe eg., select * from pwskills;




-- 2. What is the purpose of SQL constraints? Name and describe three common types
-- of constraints, providing a simple scenario where each would be useful.

-- - Constraints are the rules applied to the table column to control what data is allowed.

--   Three common types of constraints are :
--   1. primary key -> means every row has unique value and No null values are present in that particular column in which primary key is applied.

--   2. Foreign key -> Means primary key of one table is present in other table as an reference.

--   3. Auto increement -> No need for insert the data auto increement automaticlly insert the data sequentally



-- 3.  Explain the difference between LIMIT and OFFSET clauses in SQL. How
-- would you use them together to retrieve the third page of results, assuming each page has 10 records?

-- -  LIMIT specifies the number of rows to return, while OFFSET specifies how many rows to skip before starting to return rows.

--   For eg., 
-- select * from page
-- limit 30 offset 20;


-- 4.: What is a Common Table Expression (CTE) in SQL, and what are its main
-- benefits? Provide a simple SQL example demonstrating its usage.

-- - A CTE is a temporary named result set that you define using the WITH clause and use within a query.

--   For eg.,

--   with cte as (
--    select * from pwskills
--     )
--     select * from cte;

-- 5. Describe the concept of SQL Normalization and its primary goals. Briefly
-- explain the first three normal forms (1NF, 2NF, 3NF).

-- - Normalization = organizing data to reduce redundancy and improve consistency.

--   1NF → Atomic values (no multiple values in one column)

--   2NF → No partial dependency (depend on full primary key)

--   3NF → No transitive dependency (non-key depends only on key)


-- 6. Create a database named ECommerceDB and perform the following task


CREATE DATABASE ECommerceDB;
USE ECommerceDB;


CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL UNIQUE,
    CategoryID INT,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);



INSERT INTO Categories VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home Goods'),
(4, 'Apparel');

INSERT INTO Products VALUES
(101, 'Laptop Pro', 1, 1200.00, 50),
(102, 'SQL Handbook', 2, 45.50, 200),
(103, 'Smart Speaker', 1, 99.99, 150),
(104, 'Coffee Maker', 3, 75.00, 80),
(105, 'Novel: The Great SQL', 2, 25.00, 120),
(106, 'Wireless Earbuds', 1, 150.00, 100),
(107, 'Blender X', 3, 120.00, 60),
(108, 'T-Shirt Casual', 4, 20.00, 300);

INSERT INTO Customers VALUES
(1, 'Alice Wonderland', 'alice@example.com', '2023-01-10'),
(2, 'Bob the Builder', 'bob@example.com', '2022-11-25'),
(3, 'Charlie Chaplin', 'charlie@example.com', '2023-03-01'),
(4, 'Diana Prince', 'diana@example.com', '2021-04-26');

INSERT INTO Orders VALUES
(1001, 1, '2023-04-26', 1245.50),
(1002, 2, '2023-10-12', 99.99),
(1003, 1, '2023-07-01', 145.00),
(1004, 3, '2023-01-14', 150.00),
(1005, 2, '2023-09-24', 120.00),
(1006, 1, '2023-06-19', 20.00);

-- 7 : Generate a report showing CustomerName, Email, and the
-- TotalNumberofOrders for each customer. Include customers who have not placed
-- any orders, in which case their TotalNumberofOrders should be 0. Order the results
-- by CustomerName.

select c.CustomerName , c.Email , count(o.OrderID) as TotalNumberofOrders from customers c
left join orders o on c.CustomerID = o.CustomerID
group by c.CustomerName , c.Email 
order by c.CustomerName;

-- 8. Retrieve Product Information with Category: Write a SQL query to
-- display the ProductName, Price, StockQuantity, and CategoryName for all
-- products. Order the results by CategoryName and then ProductName alphabetically.

select p.ProductName , p.Price , p.StockQuantity , c.CategoryName from products p
left join categories c on c.CategoryID = p.CategoryID
order by c.CategoryName, p.ProductName  asc;

-- 9. Write a SQL query that uses a Common Table Expression (CTE) and a
-- Window Function (specifically ROW_NUMBER() or RANK()) to display the
-- CategoryName, ProductName, and Price for the top 2 most expensive products in
-- each CategoryName.
with category as ( 
    select CategoryId , CategoryName from categories
),
product as (
    select ProductName , Price , CategoryId from products
),
ranked as (
    select 
        c.categoryName , 
        p.productname , 
        p.price , 
        row_number() over(
            partition by c.CategoryId  
            order by price desc
        ) as top2_exp_products
    from product p
    join category c 
        on c.categoryid = p.categoryid
)

select * 
from ranked 
where top2_exp_products <= 2;

