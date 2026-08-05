-- ============================================================
-- 10. HIGH-VALUE ORDERS
-- Skill: WHERE with comparison operators, ORDER BY, LIMIT
-- Business question: What do our biggest single transactions
-- look like, and are they concentrated in one product or
-- customer?
-- ============================================================

-- Top 10 highest-value orders overall
SELECT OrderID, CustomerID, Product, Quantity, TotalPrice, OrderStatus
FROM orders
ORDER BY TotalPrice DESC
LIMIT 10;

-- Orders above $3,000 (roughly the outlier threshold found in the
-- Project 2 EDA boxplot analysis), filtered with WHERE
SELECT OrderID, CustomerID, Product, Quantity, TotalPrice
FROM orders
WHERE TotalPrice > 3000
ORDER BY TotalPrice DESC;

-- Combine WHERE + LIKE pattern matching: large Gmail-style
-- addresses aren't in this dataset, so instead demonstrate LIKE
-- on the ShippingAddress column (e.g. everyone on "Main St")
SELECT OrderID, CustomerID, ShippingAddress, TotalPrice
FROM orders
WHERE ShippingAddress LIKE '%Main St%'
ORDER BY TotalPrice DESC
LIMIT 10;
