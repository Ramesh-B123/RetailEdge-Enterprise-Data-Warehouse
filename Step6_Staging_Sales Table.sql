USE RetailEdgeDW;
GO

CREATE TABLE Staging_Sales (
    StagingID           INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    OrderNumber         VARCHAR(20)        NULL,
    OrderDate           DATE               NULL,
    CustomerID          VARCHAR(10)        NULL,
    CustomerName        VARCHAR(100)       NULL,
    CustomerCity        VARCHAR(50)        NULL,
    CustomerPhone       VARCHAR(15)        NULL,
    CustomerEmail       VARCHAR(100)       NULL,
    CustomerSegment     VARCHAR(20)        NULL,
    ProductSKU          VARCHAR(20)        NULL,
    ProductName         VARCHAR(100)       NULL,
    ProductFamily       VARCHAR(100)       NULL,
    Brand               VARCHAR(50)        NULL,
    SubCategory         VARCHAR(50)        NULL,
    Category            VARCHAR(50)        NULL,
    Department          VARCHAR(50)        NULL,
    Size                VARCHAR(20)        NULL,
    Color               VARCHAR(20)        NULL,
    Storage             VARCHAR(20)        NULL,
    UnitPrice           DECIMAL(10,2)      NULL,
    CostPrice           DECIMAL(10,2)      NULL,
    StoreID             VARCHAR(10)        NULL,
    StoreName           VARCHAR(100)       NULL,
    StoreCity           VARCHAR(50)        NULL,
    StoreRegion         VARCHAR(50)        NULL,
    StoreManager        VARCHAR(100)       NULL,
    Quantity            INT                NULL,
    DiscountAmount      DECIMAL(10,2)      NULL,
    IsProcessed         CHAR(3)            NOT NULL DEFAULT 'No',
    LoadedDate          DATETIME           NOT NULL DEFAULT GETDATE(),
    SourceFile          VARCHAR(200)       NULL
);
GO

-- Verify table created correctly
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
    COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Staging_Sales'
ORDER BY ORDINAL_POSITION;