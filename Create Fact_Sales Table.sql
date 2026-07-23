USE RetailEdgeDW;
GO

CREATE TABLE Fact_Sales (
    SalesFactSK         INT IDENTITY(1,1)  NOT NULL PRIMARY KEY,
    CustomerSK          INT                NOT NULL,  -- FK to Dim_Customer
    ProductSK           INT                NOT NULL,  -- FK to Dim_Product
    StoreSK             INT                NOT NULL,  -- FK to Dim_Store
    DateSK              INT                NOT NULL,  -- FK to Dim_Date
    OrderNumber         VARCHAR(20)        NOT NULL,  -- Degenerate Dimension
    Quantity            INT                NOT NULL,
    UnitPrice           DECIMAL(10,2)      NOT NULL,
    SalesAmount         DECIMAL(10,2)      NOT NULL,
    DiscountAmount      DECIMAL(10,2)      NOT NULL DEFAULT 0,
    NetSalesAmount      DECIMAL(10,2)      NOT NULL,
    CreatedDate         DATETIME           NOT NULL DEFAULT GETDATE(),
    LoadedBy            VARCHAR(50)        NOT NULL DEFAULT 'InitialLoad',

    -- Foreign Key Constraints
    CONSTRAINT FK_Fact_Customer  FOREIGN KEY (CustomerSK)
        REFERENCES Dim_Customer(CustomerSK),
    CONSTRAINT FK_Fact_Product   FOREIGN KEY (ProductSK)
        REFERENCES Dim_Product(ProductSK),
    CONSTRAINT FK_Fact_Store     FOREIGN KEY (StoreSK)
        REFERENCES Dim_Store(StoreSK),
    CONSTRAINT FK_Fact_Date      FOREIGN KEY (DateSK)
        REFERENCES Dim_Date(DateSK)
);
GO

-- Verify table and foreign keys created correctly
SELECT 
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
    COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Fact_Sales'
ORDER BY ORDINAL_POSITION;