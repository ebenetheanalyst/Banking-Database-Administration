USE BankingDB;
GO

-- 1. Test foreign key enforcement
-- Expected to fail because CustomerID 999 does not exist.

INSERT INTO dbo.Accounts
    (CustomerID, BranchID, AccountNumber, AccountType, Balance)
VALUES
    (999, 1, '1000000099', 'Savings', 10000);
GO

-- 2. Test customer deletion
-- Expected to fail because CustomerID 1
-- still has an account referencing them.

BEGIN TRANSACTION;

DELETE FROM dbo.Customers
WHERE CustomerID = 1;

ROLLBACK TRANSACTION;
GO