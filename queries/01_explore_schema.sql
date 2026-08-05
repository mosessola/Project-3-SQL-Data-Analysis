-- ============================================================
-- 01. EXPLORE THE SCHEMA
-- Skill: basic SELECT
-- Business question: What does the raw data look like, and
-- how big is the dataset we're working with?
-- ============================================================

-- Peek at the first 10 rows to understand the table shape
SELECT *
FROM orders
LIMIT 10;

-- How many total order records are we working with?
SELECT COUNT(*) AS total_orders
FROM orders;

-- What distinct values exist for key categorical columns?
SELECT DISTINCT Product FROM orders ORDER BY Product;
SELECT DISTINCT PaymentMethod FROM orders ORDER BY PaymentMethod;
SELECT DISTINCT OrderStatus FROM orders ORDER BY OrderStatus;
SELECT DISTINCT ReferralSource FROM orders ORDER BY ReferralSource;
SELECT DISTINCT CouponCode FROM orders ORDER BY CouponCode;
