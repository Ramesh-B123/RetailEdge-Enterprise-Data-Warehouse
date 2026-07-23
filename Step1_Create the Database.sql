-- Check if database already exists, drop and recreate cleanly
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'RetailEdgeDW')
BEGIN
    ALTER DATABASE RetailEdgeDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE RetailEdgeDW;
END

-- Create the warehouse database
CREATE DATABASE RetailEdgeDW;
GO

-- Switch into it
USE RetailEdgeDW;
GO

-- Confirm we are inside the right database
SELECT 
    DB_NAME()          AS CurrentDatabase,
    GETDATE()          AS CreatedAt,
    @@SERVERNAME       AS ServerName;