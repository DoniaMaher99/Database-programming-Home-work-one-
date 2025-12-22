--D.r Alaa Abo Doabeh
--Donia Alewidat
--Homework one---------------------------------------------
/*CREATE DATABASE HomeworkDB;
GO*/

USE HomeworkDB;
GO

/*-- Q1: DDL
CREATE TABLE company (
  company_name VARCHAR(100) PRIMARY KEY,
  city VARCHAR(100)
);

CREATE TABLE employee (
  ID INT PRIMARY KEY,
  person_name VARCHAR(200) NOT NULL,
  street VARCHAR(200),
  city VARCHAR(100)
);

CREATE TABLE works (
  ID INT,
  company_name VARCHAR(100),
  salary DECIMAL(12,2),
  CONSTRAINT PK_works PRIMARY KEY (ID, company_name),
  CONSTRAINT FK_works_emp FOREIGN KEY (ID) REFERENCES employee(ID),
  CONSTRAINT FK_works_comp FOREIGN KEY (company_name) REFERENCES company(company_name)
);

CREATE TABLE manages (
  ID INT PRIMARY KEY,     
  manager_id INT,        
  CONSTRAINT FK_manages_emp FOREIGN KEY (ID) REFERENCES employee(ID),
  CONSTRAINT FK_manages_mgr FOREIGN KEY (manager_id) REFERENCES employee(ID)
);

-- Q2: Bank DB DDL
CREATE TABLE branch (
  branch_name VARCHAR(100) PRIMARY KEY,
  branch_city VARCHAR(100),
  assets DECIMAL(18,2)
);

CREATE TABLE customer (
  ID VARCHAR(20) PRIMARY KEY,
  customer_name VARCHAR(200),
  customer_street VARCHAR(200),
  customer_city VARCHAR(100)
);

CREATE TABLE loan (
  loan_number INT PRIMARY KEY,
  branch_name VARCHAR(100),
  amount DECIMAL(18,2),
  CONSTRAINT FK_loan_branch FOREIGN KEY (branch_name) REFERENCES branch(branch_name)
);

CREATE TABLE borrower (
  ID VARCHAR(20),
  loan_number INT,
  CONSTRAINT PK_borrower PRIMARY KEY (ID, loan_number),
  CONSTRAINT FK_borrower_cust FOREIGN KEY (ID) REFERENCES customer(ID),
  CONSTRAINT FK_borrower_loan FOREIGN KEY (loan_number) REFERENCES loan(loan_number)
);

CREATE TABLE account (
  account_number INT PRIMARY KEY,
  branch_name VARCHAR(100),
  balance DECIMAL(18,2),
  CONSTRAINT FK_account_branch FOREIGN KEY (branch_name) REFERENCES branch(branch_name)
);

CREATE TABLE depositor (
  ID VARCHAR(20),
  account_number INT,
  CONSTRAINT PK_depositor PRIMARY KEY (ID, account_number),
  CONSTRAINT FK_depositor_cust FOREIGN KEY (ID) REFERENCES customer(ID),
  CONSTRAINT FK_depositor_acc FOREIGN KEY (account_number) REFERENCES account(account_number)
);*/
/*
-- Q2-A

SELECT c.ID
FROM customer c
WHERE EXISTS (
    SELECT 1 FROM depositor d WHERE d.ID = c.ID
)
AND NOT EXISTS (
    SELECT 1 FROM borrower b WHERE b.ID = c.ID
);*/
/*
-- Q2-B
SELECT c2.ID
FROM customer c2
CROSS JOIN customer c1
WHERE c1.ID = '12345'
  AND c2.customer_street = c1.customer_street
  AND c2.customer_city = c1.customer_city;
  */
  /*
  -- Q2-C
SELECT DISTINCT br.branch_name
FROM branch br
JOIN account a ON a.branch_name = br.branch_name
JOIN depositor d ON d.account_number = a.account_number
JOIN customer c ON c.ID = d.ID
WHERE c.customer_city = 'Harrison';
*/
-------------------------------------------------------
/* 
--Q3 — Window Functions

CREATE TABLE demand (
  day INT PRIMARY KEY,
  qty INT
);

INSERT INTO demand (day, qty) VALUES
(1,10),(2,6),(3,21),(4,9),(6,12),(7,18),(8,3),(9,6),(10,23);


SELECT
  day,
  qty,
  SUM(qty) OVER (ORDER BY day ROWS UNBOUNDED PRECEDING) AS cumQty
FROM demand
ORDER BY day;
-----------------------------------------------------------------------
CREATE TABLE product_demand (
  product CHAR(1),
  day INT,
  qty INT,
  PRIMARY KEY (product, day)
);

INSERT INTO product_demand (product, day, qty) VALUES
('A',1,10),('A',2,6),('A',3,21),('A',4,9),('A',5,19),
('B',1,12),('B',2,18),('B',3,3),('B',4,6),('B',5,23);

-- SELECT
    product, day, qty
FROM (
    SELECT
        product,
        day,
        qty,
        ROW_NUMBER() OVER (
            PARTITION BY product
            ORDER BY qty ASC
        ) AS rn
    FROM product_demand
) t
WHERE rn <= 2;
SELECT product, day, qty, rn
FROM ranked
WHERE rn <= 2
ORDER BY product, rn;


*/
