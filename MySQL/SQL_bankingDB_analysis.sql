CREATE DATABASE BankingDB;
USE BankingDB;

#----START-----
#I HAVE MADE THE TABLES AGAIN BECAUSE THERE WERE SOME COLUMNS MISSING IN THE TABLE WE ADDED IN CLASS, SO BE SURE TO DROP YOUR EARLIER TABLES BEFORE MAKING THE TABLES AGAIN

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE,
    DateOfBirth DATE
);


CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(12,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionDate DATE,
    Amount DECIMAL(12,2),
    TransactionType VARCHAR(20),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);


CREATE TABLE Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(150),
    BranchPhone VARCHAR(15)
);


CREATE TABLE AccountBranches (
    AccountID INT,
    BranchID INT,
    AssignmentDate DATE,
    PRIMARY KEY (AccountID, BranchID),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);


CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanAmount DECIMAL(12,2),
    InterestRate DECIMAL(4,2),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Customers VALUES
(101,'Rahul','Sharma','rahul.sharma@gmail.com','9999999999','2025-04-15','1998-07-12'),
(102,'Priya','Patil','priya.patil@gmail.com','9988776655','2025-05-03','2000-09-20'),
(103,'Amit','Joshi','amit.joshi@gmail.com','9123456780','2025-06-01','1995-03-15'),
(104,'Sneha','Kulkarni','sneha.k@gmail.com','9234567891','2025-06-02','1999-11-25'),
(105,'Rohit','Verma','rohit.verma@gmail.com','9345678912','2025-06-03','1997-08-10'),
(106,'Neha','Singh','neha.singh@gmail.com','9456789123','2025-06-04','2001-02-18'),
(107,'Karan','Mehta','karan.mehta@gmail.com','9567891234','2025-06-05','1996-06-30');

INSERT INTO Accounts VALUES
(201,101,'Savings',25000),
(202,102,'Current',40000),
(203,103,'Savings',30000),
(204,104,'Current',45000),
(205,105,'Savings',20000),
(206,106,'Current',50000),
(207,107,'Savings',35000);

INSERT INTO Transactions VALUES
(301,201,'2025-06-01',5000,'Credit'),
(302,201,'2025-06-02',2000,'Debit'),
(303,202,'2025-06-03',10000,'Credit'),
(304,202,'2025-06-04',3000,'Debit'),
(305,201,'2025-06-05',1500,'Debit');

INSERT INTO Branches VALUES
(401,'Andheri Branch','Mumbai Andheri East','9871111111'),
(402,'Borivali Branch','Mumbai Borivali West','9872222222'),
(403,'Thane Branch','Thane West','9873333333'),
(404,'Pune Branch','Pune Shivajinagar','9874444444'),
(405,'Navi Mumbai Branch','Vashi','9875555555');

INSERT INTO AccountBranches VALUES
(201,401,'2025-05-01'),
(201,402,'2025-05-02'),
(202,403,'2025-05-03'),
(202,404,'2025-05-04'),
(201,405,'2025-05-05');

INSERT INTO Loans VALUES
(501,101,500000,8.5,'2025-01-01','2030-01-01'),
(502,102,300000,9.0,'2025-02-01','2029-02-01'),
(503,101,200000,7.5,'2025-03-01','2028-03-01'),
(504,102,150000,8.0,'2025-04-01','2027-04-01'),
(505,101,100000,9.5,'2025-05-01','2026-05-01');

select * from customers;
select * from accounts;
select * from transactions;
select * from branches;
select * from loans;
select * from accountbranches;

update Customers
set phone="9999999999"
where CustomerID=101;

SELECT * FROM customers
WHERE CustomerID =101;

ALTER TABLE customers
ADD constraint uq_Email Unique(Email);

select * from customers;

SELECT FirstName, LastName, Email, Phone
FROM Customers;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

SELECT *
FROM Accounts
WHERE Balance>25000;

SELECT * FROM transactions
WHERE AMOUNT BETWEEN 5000 AND 20000;

select * from customers
WHERE CustomerID IN (101,102,103);

select * from customers
WHERE FirstName LIKE 'R%';

select * from customers
order by FirstName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT *
FROM Accounts
ORDER BY Balance DESC
limit 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

insert into Customers(customerID,FirstName,LastName,Email,AccountCreationDate,DateOfBirth)
values(111,'Ancel','Monteiro','ancel.monteiro@gmail.com','2025-05-25','2005-07-29');

select* from customers;

SELECT *
FROM Customers
WHERE Phone IS NULL;

SELECT *
FROM Customers
WHERE Email IS NOT NULL;


SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT * FROM transactions
ORDER BY TransactionDate;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

SELECT *
FROM Customers
WHERE FirstName LIKE 'A%';

SELECT *
FROM Customers
WHERE Email LIKE '%gmail%';

SELECT *
FROM Customers
WHERE LastName LIKE '%kar';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

select * 
FROM transactions
WHERE TransactionType in ('Deposit','Withdrawal');

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,105);

SELECT *
FROM Customers
ORDER BY LASTNAME ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

SELECT *
FROM Accounts
ORDER BY Balance DESC
limit 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

select sum(balance) as Total_Balance 
from accounts;

select sum(balance) as Total_Balance 
from accounts
where AccountType="Savings";

select avg(balance) as Avg_Balance 
from accounts
where AccountType="Savings";

select max(balance) as Max_Balance
from accounts;

#order by can be used as well when agg func is not allowed

select min(balance) as Min_Balance 
from accounts;

select AccountType,sum(Balance) as Total_Balance
from accounts
group by AccountType;

SELECT COUNT(*) FROM customers;

select AccountType,sum(balance) as Total_Balance
from accounts
group by AccountType having sum(Balance)>120000;

