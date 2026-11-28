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
