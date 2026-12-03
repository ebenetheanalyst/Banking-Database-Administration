
CREATE TABLE dbo.Branches
(
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    BranchCode VARCHAR(20) NOT NULL UNIQUE,
    Address VARCHAR(200),
    City VARCHAR(50)
);
GO

CREATE TABLE dbo.Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(20),
    DateOfBirth DATE,
    CreatedAt DATETIME2 NOT NULL
        DEFAULT SYSDATETIME()
);
GO

CREATE UNIQUE INDEX UX_Customers_Email
ON dbo.Customers(Email)
WHERE Email IS NOT NULL;
GO

SELECT
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME;

USE BankingDB;
GO
-- Create Employee Table
CREATE TABLE dbo.Employees
(
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    BranchID INT NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    JobTitle VARCHAR(50),
    HireDate DATE,
    CONSTRAINT FK_Employees_Branches
        FOREIGN KEY (BranchID)
        REFERENCES dbo.Branches(BranchID)
);
GO

CREATE TABLE dbo.Accounts
(
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    BranchID INT NOT NULL,
    AccountNumber VARCHAR(20) NOT NULL UNIQUE,
    AccountType VARCHAR(30) NOT NULL,
    Balance DECIMAL(19,4) NOT NULL DEFAULT 0,
    AccountStatus VARCHAR(20) NOT NULL DEFAULT 'Active',
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    CONSTRAINT FK_Accounts_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID),

    CONSTRAINT FK_Accounts_Branches
        FOREIGN KEY (BranchID)
        REFERENCES dbo.Branches(BranchID),

    CONSTRAINT CK_Accounts_Balance
        CHECK (Balance >= 0)
);
GO
--- Creating The Transaction table

CREATE TABLE dbo.Transactions
(
    TransactionID BIGINT IDENTITY(1,1) PRIMARY KEY,
    TransactionType VARCHAR(30) NOT NULL,
    TransactionStatus VARCHAR(20) NOT NULL
        DEFAULT 'Pending',
    Amount DECIMAL(19,4) NOT NULL,
    ReferenceNumber VARCHAR(50) NOT NULL UNIQUE,
    TransactionDate DATETIME2 NOT NULL
        DEFAULT SYSDATETIME(),

    Description VARCHAR(200),

    CONSTRAINT CK_Transactions_Amount
        CHECK (Amount > 0),

    CONSTRAINT CK_Transactions_Type
        CHECK (TransactionType IN
        ('Deposit', 'Withdrawal', 'Transfer')),

    CONSTRAINT CK_Transactions_Status
        CHECK (TransactionStatus IN
        ('Pending', 'Completed', 'Failed', 'Reversed'))
);
GO



SELECT
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME;