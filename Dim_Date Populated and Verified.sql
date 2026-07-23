-- Spot check financial year and quarter logic
SELECT
    FullDate,
    MonthName,
    FinancialQuarter,
    FinancialYear,
    IsWeekend
FROM Dim_Date
WHERE FullDate IN (
    '2024-04-01',  -- Should be Q1 FY2024-25
    '2024-07-01',  -- Should be Q2 FY2024-25
    '2024-10-01',  -- Should be Q3 FY2024-25
    '2025-01-01',  -- Should be Q4 FY2024-25
    '2025-04-01'   -- Should be Q1 FY2025-26
);