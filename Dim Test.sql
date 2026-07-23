-- Find the deliberate ambiguity planted in staging
-- Same CustomerID appearing under different cities
SELECT
    CustomerID,
    CustomerName,
    CustomerCity,
    COUNT(*)            AS Occurrences,
    MIN(OrderDate)      AS FirstSeen,
    MAX(OrderDate)      AS LastSeen,
    COUNT(DISTINCT StoreID) AS BranchCount
FROM Staging_Sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID, CustomerName, CustomerCity
ORDER BY CustomerID, Occurrences DESC;