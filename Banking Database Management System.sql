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

DELETE FROM Transactions 
WHERE TransactionID=302;

SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID=202;

SELECT * FROM Accounts;



