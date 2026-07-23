USE RetailEdgeDW;
GO

CREATE TABLE Dim_Store (
    StoreSK             INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,  -- Surrogate Key
    StoreID             VARCHAR(10)        NOT NULL,  -- Business Key
    StoreName           VARCHAR(100)       NOT NULL,  -- Type 1
    City                VARCHAR(50)        NOT NULL,  -- Type 1
    Region              VARCHAR(50)        NOT NULL,  -- Type 1
    StoreManager        VARCHAR(100)       NULL,      -- Type 1
    StoreSize           VARCHAR(20)        NULL,      -- Type 1
    OpenDate            DATE               NOT NULL,
    IsActive            CHAR(3)            NOT NULL DEFAULT 'Yes',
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
WHERE TABLE_NAME = 'Dim_Store'
ORDER BY ORDINAL_POSITION;