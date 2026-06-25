use BankingDB;
CREATE TABLE AccountBranches (
    AccountID INT,
    BranchID INT,
    AssignmentDate DATE,
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

insert into customers
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
Values
(101,"Rahul","Sharma","rahul.sharma@gmail.com","9876543210","2025-04-15","1998-07-12");

insert into customers
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
Values
(102,"Priya","Patil","priya.patil@gmail.com","9988776655","2025-05-03","2009-09-20");

select * from customers;

insert into accounts
(AccountID,CustomerID,AccountType,Balance)
values
(201,101,"Savings",25000);

insert into accounts
(AccountID,CustomerID,AccountType,Balance)
values
(202,102,"Current",40000);

select * from accounts;

insert into transactions
(TransactionID,AccountID,TransactionDate,Amount,transactionType)
values
(301,201,"2025-06-01",5000,"Credit"),
(302,201,"2025-06-02",2000,"Debit");

insert into branches
(branchID,BranchName,BranchAddress,BranchPhone)
values
(401,"AndheriBranch","Mumbai AndheriEast","9871111111"),
(402,"BorivaliBranch","Mumbai BorivaliWest","9872222222");

insert into accountbranches
(AccountID,BranchID,AssignmentDate)
Values
(201,401,"2025-05-01"),
(201,402,"2025-05-02");

insert into Loans
(LoanID,CustomerID,LoanAmount,InterestRate,StartDate,EndDate)
Values
(501,101,500000,8.5,"2025-01-01","2030-01-01"),
(502,102,300000,9.0,"2025-02-01","2030-02-01");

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

describe customers;

UPDATE customers
SET Email="priya.patil@gmail.com"
where CustomerID=102;

select * from customers
Where CustomerID=102;

DELETE FROM Transactions
where TransactionID=302;

select * from Transactions;

DELETE FROM Accounts
WHERE AccountID=202;

desc accounts;
drop table customers;
drop table accountbranches;
drop table branches;
drop table loans;
drop table transactions;
drop table accounts;