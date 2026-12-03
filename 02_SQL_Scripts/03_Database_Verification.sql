USE BankingDB;
GO

-- 1. Check all database tables
SELECT
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO

-- 2. Check record counts
SELECT 'Branches' AS TableName, COUNT(*) AS RecordCount
FROM dbo.Branches

UNION ALL

SELECT 'Customers', COUNT(*)
FROM dbo.Customers

UNION ALL

SELECT 'Employees', COUNT(*)
FROM dbo.Employees

UNION ALL

SELECT 'Accounts', COUNT(*)
FROM dbo.Accounts;
GO

-- 3. View customers and their accounts
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    a.AccountID,
    a.AccountNumber,
    a.AccountType,
    a.Balance
FROM dbo.Customers AS c

LEFT JOIN dbo.Accounts AS a
    ON c.CustomerID = a.CustomerID

ORDER BY c.CustomerID;
GO

-- 4. View all account balances
SELECT
    AccountID,
    AccountNumber,
    AccountType,
    Balance,
    AccountStatus
FROM dbo.Accounts
ORDER BY AccountID;
GO