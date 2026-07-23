USE RetailEdgeDW;
GO

CREATE TABLE Dim_Product (
    ProductSK           INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,  -- Surrogate Key
    ProductSKU          VARCHAR(20)        NOT NULL,  -- Business Key
    ProductName         VARCHAR(100)       NOT NULL,  -- Type 1
    ProductFamily       VARCHAR(100)       NOT NULL,  -- Type 1
    Brand               VARCHAR(50)        NOT NULL,  -- Type 1
    SubCategory         VARCHAR(50)        NOT NULL,  -- Type 2
    Category            VARCHAR(50)        NOT NULL,  -- Type 2
    Department          VARCHAR(50)        NOT NULL,  -- Type 2
    Size                VARCHAR(20)        NULL,      -- Type 1 variant attribute
    Color               VARCHAR(20)        NULL,      -- Type 1 variant attribute
    Storage             VARCHAR(20)        NULL,      -- Type 1 variant attribute
    UnitPrice           DECIMAL(10,2)      NOT NULL,  -- Type 2
    CostPrice           DECIMAL(10,2)      NOT NULL,  -- Type 2
    IsActive            CHAR(3)            NOT NULL DEFAULT 'Yes',  -- Type 1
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
WHERE TABLE_NAME = 'Dim_Product'
ORDER BY ORDINAL_POSITION;