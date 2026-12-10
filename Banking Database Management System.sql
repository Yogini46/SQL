-- LAB 1 =============================================================================================================
SHOW DATABASES;

CREATE DATABASE BankingDB;
USE BankingDB;

CREATE TABLE Customers(
Customer_ID INT PRIMARY KEY,
First_Name VARCHAR(50),
Last_Name VARCHAR(50),
Email VARCHAR(100),
Phone VARCHAR(50),
AccountCreationDate DATE
);

DESC Customers;

-- LAB 2==============================================================================================================

CREATE TABLE Accounts(
AccountID INT,
AccountType VARCHAR(20),
Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
TransactionID INT,
TransactionDate DATE,
Amount DECIMAL(10,2),
TransactionType VARCHAR(20)
);

CREATE TABLE Branches(
BranchID INT,
BranchName VARCHAR(100),
BranchAddress VARCHAR(200),
BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches(
AssignmentDate DATE
);

CREATE TABLE Loans(
LoanID INT,
LoanAmount DECIMAL(10,2),
InterestRate Decimal(5,2),
StartDate DATE,
EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

DROP TABLE AccountBranches;

ALTER TABLE Customers
ADD PRIMARY KEY (Customer_ID);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(Customer_ID);

ALTER TABLE Customers
MODIFY First_Name VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

ALTER TABLE Accounts
ADD BranchID INT;

ALTER TABLE Branches
ADD PRIMARY KEY (BranchID);

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branches
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

ALTER TABLE Transactions 
ADD AccountID INT PRIMARY KEY;

ALTER TABLE Accounts
ADD PRIMARY KEY (AccountID);

ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Accounts
FOREIGN KEY (AccountID)
REFERENCES Accounts(AccountID);

ALTER TABLE Loans
ADD CustomerID INT;

ALTER TABLE Loans
ADD CONSTRAINT FK_Loans_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(Customer_ID);

-- LAB 3 ============================================================================================================================

INSERT INTO Customers
(Customer_ID, First_Name, Last_Name, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

INSERT INTO Accounts
(AccountID,CustomerID, AccountType, Balance)
VALUES
(201,101,"Savings",25000);

INSERT INTO Customers
(Customer_ID, First_Name, Last_Name,Email,Phone, DateofBirth)
VALUES
(102,'Yogini','Bhamare','ypbhamare145@gmail.com','9876543210','2005-04-01'),
(103,'Rahul','Patil','rahul.patil@gmail.com','9876543211','2004-08-15'),
(104,'Sneha','Shinde','sneha.shinde@gmail.com','9876543212','2005-02-20'),
(105,'Amit','Deshmukh','amit.deshmukh@gmail.com','9876543213','2004-11-10');

Select * from Accounts;

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(301,'Pune Main Branch','FC Road, Pune','9876543210'),
(302,'Mumbai Branch','Andheri, Mumbai','9876543211'),
(303,'Nashik Branch','College Road, Nashik','9876543212'),
(304,'Satara Branch','Powai Naka, Satara','9876543213'),
(305,'Nagpur Branch','Dharampeth, Nagpur','9876543214');


INSERT INTO Accounts
(AccountID, AccountType, Balance, CustomerID, BranchID)
VALUES
(202,'Current',50000.00,102,302),
(203,'Savings',35000.00,103,301),
(204,'Salary',45000.00,104,303),
(205,'Savings',60000.00,105,302);

INSERT INTO Transactions
(TransactionID, TransactionDate, Amount, TransactionType, AccountID)
VALUES
(401,'2026-01-10',5000.00,'Deposit',201),
(402,'2026-01-12',2000.00,'Withdrawal',202),
(403,'2026-01-15',7500.00,'Deposit',203),
(404,'2026-01-18',1500.00,'Withdrawal',204),
(405,'2026-01-20',10000.00,'Deposit',205);

select * from loans;

INSERT INTO Loans
(LoanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID)
VALUES
(501,500000.00,8.50,'2026-01-01','2031-01-01',101),
(502,300000.00,9.00,'2026-02-01','2031-02-01',102),
(503,750000.00,7.50,'2026-03-01','2036-03-01',103),
(504,400000.00,8.75,'2026-04-01','2031-04-01',104),
(505,600000.00,9.25,'2026-05-01','2036-05-01',105);

SET SQL_SAFE_UPDATES=0;

UPDATE Customers
SET Phone ="9999999999"
WHERE Customer_ID=101;

SELECT * FROM Customers
WHERE Customer_ID=101;

UPDATE Customers
SET Email="rahul.sharma@gmail.com"
WHERE Customer_ID=101;

SELECT * FROM Customers
WHERE Customer_ID=101;

-- Update the following banking records in the BankingDB database using UPDATE commands:

-- Modify the balance of AccountID 201 to 30000
-- Verify all updated records using SELECT queries.

UPDATE Accounts
SET Balance =30000
WHERE AccountID=201;

SELECT * FROM Accounts
WHERE AccountID=201;

SELECT * FROM Accounts;

DELETE FROM Transactions 
WHERE TransactionID=302;

SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID=202;

SELECT * FROM Accounts;







