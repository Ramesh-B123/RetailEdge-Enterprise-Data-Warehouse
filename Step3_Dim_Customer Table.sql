USE RetailEdgeDW;
GO

CREATE TABLE Dim_Customer (
    CustomerSK          INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,  -- Surrogate Key
    CustomerID          VARCHAR(10)        NOT NULL,  -- Business Key
    CustomerName        VARCHAR(100)       NOT NULL,  -- Type 1
    City                VARCHAR(50)        NOT NULL,  -- Type 2
    PhoneNumber         VARCHAR(15)        NULL,      -- Type 1
    Email               VARCHAR(100)       NULL,      -- Type 1
    CustomerSegment     VARCHAR(20)        NOT NULL,  -- Type 2
    StartDate           DATE               NOT NULL,
    EndDate             DATE               NULL,
    IsCurrent           CHAR(3)            NOT NULL DEFAULT 'Yes',
    CreatedDate         DATETIME           NOT NULL DEFAULT GETDATE(),
    ModifiedDate        DATETIME           NOT NULL DEFAULT GETDATE(),
    LoadedBy            VARCHAR(50)        NOT NULL DEFAULT 'InitialLoad'
);
GO

-- Verify table created correctly
SELECT 
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
    COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Dim_Customer'
ORDER BY ORDINAL_POSITION;