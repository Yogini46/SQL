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

