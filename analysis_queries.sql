-- Tea shop portfolio practice queries
-- Import the Sales Data, Customers, Inventory, and Employees sheets as
-- SalesData, Customers, Inventory, and Employees. Export dates as YYYY-MM-DD.

-- 1. Overall sales measures
SELECT
    ROUND(SUM(Units * `Unit Price`), 2) AS total_revenue,
    SUM(Units) AS units_sold,
    COUNT(*) AS sales_records,
    ROUND(AVG(Units * `Unit Price`), 2) AS average_line_revenue
FROM SalesData;

-- 2. Revenue and units by month
SELECT
    substr(Date, 1, 7) AS sales_month,
    ROUND(SUM(Units * `Unit Price`), 2) AS revenue,
    SUM(Units) AS units_sold
FROM SalesData
GROUP BY substr(Date, 1, 7)
ORDER BY sales_month;

-- 3. Revenue by category
SELECT
    Category,
    ROUND(SUM(Units * `Unit Price`), 2) AS revenue,
    SUM(Units) AS units_sold
FROM SalesData
GROUP BY Category
ORDER BY revenue DESC;

-- 4. Product ranking
SELECT
    Product,
    Category,
    SUM(Units) AS units_sold,
    ROUND(SUM(Units * `Unit Price`), 2) AS revenue
FROM SalesData
GROUP BY Product, Category
ORDER BY revenue DESC;

-- 5. Regional performance
SELECT
    Region,
    ROUND(SUM(Units * `Unit Price`), 2) AS revenue,
    SUM(Units) AS units_sold
FROM SalesData
GROUP BY Region
ORDER BY revenue DESC;

-- 6. Inventory items at or below their sample reorder level
SELECT
    `Product ID`,
    Product,
    `On Hand`,
    `Reorder Level`,
    CASE
        WHEN `On Hand` <= `Reorder Level` THEN 'Review reorder'
        ELSE 'Within sample threshold'
    END AS inventory_review
FROM Inventory
ORDER BY (`On Hand` - `Reorder Level`), Product;

-- 7. Join sales to customer and inventory attributes
SELECT
    s.`Order ID`,
    s.Date,
    s.Product,
    i.Supplier,
    c.Segment,
    c.Channel,
    s.Region,
    s.Units,
    ROUND(s.Units * s.`Unit Price`, 2) AS revenue
FROM SalesData AS s
LEFT JOIN Customers AS c
    ON s.`Customer ID` = c.`Customer ID`
LEFT JOIN Inventory AS i
    ON s.`Product ID` = i.`Product ID`
ORDER BY s.Date, s.`Order ID`;
