USE BankingDB;
GO

INSERT INTO dbo.Branches
    (BranchName, BranchCode, Address, City)
VALUES
    ('Abuja Main Branch', 'ABJ001', 'Central Business District', 'Abuja'),
    ('Lagos Island Branch', 'LAG001', 'Marina Road', 'Lagos');
GO

INSERT INTO dbo.Customers
    (FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
    ('John', 'Adebayo', 'john@email.com', '08011111111', '1995-04-12'),
    ('Mary', 'Johnson', 'mary@email.com', '08022222222', '1998-08-20'),
    ('David', 'Okafor', 'david@email.com', '08033333333', '1992-11-15'),
    ('Grace', 'Williams', 'grace@email.com', '08044444444', '1997-02-10'),
    ('Peter', 'Adekunle', 'peter@email.com', '08055555555', '1994-06-25');
GO

INSERT INTO dbo.Employees
    (BranchID, FirstName, LastName, JobTitle, HireDate)
VALUES
    (1, 'Samuel', 'Bello', 'Branch Manager', '2022-01-10'),
    (1, 'Esther', 'James', 'Account Officer', '2023-03-15'),
    (2, 'Michael', 'Obi', 'Branch Manager', '2021-06-20');
GO

INSERT INTO dbo.Accounts
    (CustomerID, BranchID, AccountNumber, AccountType, Balance)
VALUES
    (1, 1, '1000000001', 'Savings', 50000),
    (2, 1, '1000000002', 'Current', 120000),
    (3, 2, '1000000003', 'Savings', 75000),
    (4, 2, '1000000004', 'Savings', 90000),
    (5, 1, '1000000005', 'Current', 200000);
GO