--- find second largest salary from employee table

SELECT 
    MAX(Salary) as highest_salary
FROM SalesDB.Sales.Employees
--- compares salary lesser than high salary and gives second highest
WHERE Salary < (select MAX(salary) FROM SalesDB.Sales.Employees)
;
--- find nth highest salary
SELECT 
    Salary
from (
    select 
        Salary,
        DENSE_RANK() OVER(order BY Salary desc ) as salary_rank
    from SalesDB.Sales.Employees
) ranked
WHERE salary_rank=2

--- find employees earning more than 70k
SELECT 
    Salary
FROM SalesDB.Sales.Employees
WHERE Salary>70000;

SELECT top 5
    *
FROM SalesDB.Sales.Orders
ORDER BY OrderDate DESC 


SELECT 
    *
FROM SalesDB.Sales.Orders
where OrderStatus IN ('shipped','delivered')

SELECT distinct Category
FROM SalesDB.Sales.Products

--- orders last 30 days
SELECT
    *
FROM SalesDB.Sales.Orders
WHERE OrderDate >= DATEADD(day, -30, GETDATE())

--- products priced between 50 and 200
SELECT * FROM SalesDB.Sales.Products WHERE Price BETWEEN 10 and 40

---  sort employees by department, then by salary descending within each department
SELECT * FROM SalesDB.Sales.Employees
--- ORDER BY Department, Salary DESC
WHERE FirstName LIKE 'K%'

--- joins
--- list each order alongside the customer's name 
SELECT 
 o.OrderID,
 s.FirstName
FROM SalesDB.Sales.Orders o
--- INNER JOIN Sales.Customers c
--- ON o.OrderID=c.CustomerID
LEFT JOIN Sales.Customers s
ON o.OrderID = s.CustomerID

SELECT 
 *
FROM SalesDB.Sales.Orders o
FULL OUTER JOIN Sales.Customers c
on o.CustomerID=c.CustomerID
WHERE o.CustomerID is  NULL OR c.CustomerID is NULL

SELECT p.Product, o.OrderStatus FROM sales.Products p
LEFT JOIN Sales.Orders o
on p.ProductID = o.ProductID
WHERE o.OrderID is NULL

-- count how many orders each customer has placed including customers with zero orders.
SELECT c.FirstName,
count(o.OrderID) as total_orders
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
on c.CustomerID=o.CustomerID
GROUP BY c.FirstName


SELECT 
o.OrderID,
c.FirstName,
p.Product
FROM Sales.Orders o
JOIN Sales.Customers c on o.CustomerID=c.CustomerID
JOIN Sales.Products p on o.ProductID=p.ProductID


-- all orders along with count per order
SELECT 
o.OrderID,
COUNT(o.OrderID) as item_count
FROM Sales.Orders o

-- most recent order and null if none



SELECT CustomerID,
COUNT(distinct CustomerID)
From Sales.Customers 
GROUP BY CustomerID

--completed vd cancelled
SELECT 
SUM(case when OrderStatus='shipped' then 1 else 0 end) as completed_orders,
SUM(case when OrderStatus='delivered' then 1 else 0 end) as cancelled_orders
FROM Sales.Orders


SELECT Department,
MIN(Salary) as min_sal,
MAX(Salary) as max_sal,
avg(Salary) as avg_sal
FROM Sales.Employees
GROUP BY Department


SELECT DATETRUNC(MONTH, orderDate) as month_ord,
COUNT(*)
from Sales.Orders
GROUP BY DATETRUNC(MONTH, orderDate) ORDER BY DATETRUNC(MONTH, orderDate) DESC

--avg value per customer only if customers with 5+ orders
SELECT 
CustomerID,
avg(Sales)
FROM Sales.Orders
GROUP BY CustomerID
HAVING COUNT(*)>2


-- windows
-- rank by salary highest first
SELECT FirstName,
salary,
RANK() OVER(ORDER BY salary DESC) as highest_s,
DENSE_RANK() OVER(ORDER BY salary DESC) as highest_s
FROM Sales.Employees
