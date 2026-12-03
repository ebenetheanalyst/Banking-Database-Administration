USE BankingDB;
GO

-- ==========================================
-- 1. ROLLBACK TRANSACTION
-- ==========================================

SELECT AccountID, AccountNumber, Balance
FROM dbo.Accounts
WHERE AccountID = 1;
GO

BEGIN TRANSACTION;

UPDATE dbo.Accounts
SET Balance = Balance - 5000
WHERE AccountID = 1;

SELECT AccountID, AccountNumber, Balance
FROM dbo.Accounts
WHERE AccountID = 1;

ROLLBACK TRANSACTION;
GO

-- Verify that the balance was restored
SELECT AccountID, AccountNumber, Balance
FROM dbo.Accounts
WHERE AccountID = 1;
GO


-- ==========================================
-- 2. COMMIT TRANSACTION
-- ==========================================

-- This exercise was already executed.
-- Do not uncomment and rerun casually.

-- BEGIN TRANSACTION;

-- UPDATE dbo.Accounts
-- SET Balance = Balance - 5000
-- WHERE AccountID = 1;

-- COMMIT TRANSACTION;

-- SELECT AccountID, AccountNumber, Balance
-- FROM dbo.Accounts
-- WHERE AccountID = 1;
-- GO


-- ==========================================
-- 3. TRY...CATCH AND AUTOMATIC ROLLBACK
-- ==========================================

BEGIN TRY

    BEGIN TRANSACTION;

    -- Deduct from source account
    UPDATE dbo.Accounts
    SET Balance = Balance - 5000
    WHERE AccountID = 1;

    IF @@ROWCOUNT <> 1
        THROW 50001, 'Source account update failed.', 1;

    -- Attempt to credit destination account
    -- AccountID 999 does not exist
    UPDATE dbo.Accounts
    SET Balance = Balance + 5000
    WHERE AccountID = 999;

    IF @@ROWCOUNT <> 1
        THROW 50002, 'Destination account update failed.', 1;

    COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO