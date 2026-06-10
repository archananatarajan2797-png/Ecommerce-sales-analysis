-- Top customers by sales

select c.CustomerName, 
sum(o.sales) as total_sales 
from customers c 
join orders o 
on c.CustomerID = o.CustomerID 
group by c.CustomerName 
ORDER BY total_sales desc;

-- Monthly sales trend

select 
year(OrderDate) as year, 
month(OrderDate) as Month, 
sum(sales) as revenue 
from orders 
group by year(OrderDate), month(OrderDate) 
order by year, month;

-- Top-selling products

SELECT
p.ProductName,
SUM(o.Sales) AS Revenue
FROM Products p
JOIN Orders o
ON p.ProductID = o.ProductID
GROUP BY p.ProductName
ORDER BY Revenue DESC;


