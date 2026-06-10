SELECT
CustomerID,
OrderDate,
Sales,
SUM(Sales)
OVER(
PARTITION BY CustomerID
ORDER BY OrderDate
) AS RunningTotal
FROM Orders;

-- Ranking

SELECT
CustomerID,
SUM(Sales) AS Revenue,
RANK() OVER(
ORDER BY SUM(Sales) DESC
) AS CustomerRank
FROM Orders
GROUP BY CustomerID;