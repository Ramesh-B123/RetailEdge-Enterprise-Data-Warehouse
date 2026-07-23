USE RetailEdgeDW;
GO

CREATE TABLE Dim_Date (
    DateSK              INT            NOT NULL PRIMARY KEY,  -- YYYYMMDD format
    FullDate            DATE           NOT NULL,
    DayOfWeek           VARCHAR(10)    NOT NULL,
    DayNumber           INT            NOT NULL,
    WeekNumber          INT            NOT NULL,
    MonthNumber         INT            NOT NULL,
    MonthName           VARCHAR(10)    NOT NULL,
    Quarter             INT            NOT NULL,
    FinancialQuarter    VARCHAR(5)     NOT NULL,  -- Indian FY: Apr=Q1
    FinancialYear       VARCHAR(9)     NOT NULL,  -- e.g. FY2024-25
    IsWeekend           CHAR(3)        NOT NULL,
    IsPublicHoliday     CHAR(3)        NOT NULL DEFAULT 'No',
    HolidayName         VARCHAR(50)    NULL
);
GO

-- Verify table created correctly
SELECT 
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Dim_Date'
ORDER BY ORDINAL_POSITION;