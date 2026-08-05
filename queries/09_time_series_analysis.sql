-- ============================================================
-- 09. TIME TRENDS
-- Skill: GROUP BY on a derived column, ORDER BY, aggregations
-- Business question: Is revenue growing, flat, or seasonal
-- over time, and which day of week performs best?
-- ============================================================

-- Monthly trend (OrderDate is stored as 'YYYY-MM-DD' text)
SELECT
    substr(OrderDate, 1, 7)     AS year_month,
    COUNT(*)                   AS orders,
    ROUND(SUM(TotalPrice), 2)  AS revenue
FROM orders
GROUP BY year_month
ORDER BY year_month ASC;

-- Best and worst single months by revenue
SELECT substr(OrderDate, 1, 7) AS year_month, ROUND(SUM(TotalPrice), 2) AS revenue
FROM orders
GROUP BY year_month
ORDER BY revenue DESC
LIMIT 1;

SELECT substr(OrderDate, 1, 7) AS year_month, ROUND(SUM(TotalPrice), 2) AS revenue
FROM orders
GROUP BY year_month
ORDER BY revenue ASC
LIMIT 1;

-- Day-of-week trend (0=Sunday ... 6=Saturday in SQLite's strftime)
SELECT
    CASE strftime('%w', OrderDate)
        WHEN '0' THEN 'Sunday'
        WHEN '1' THEN 'Monday'
        WHEN '2' THEN 'Tuesday'
        WHEN '3' THEN 'Wednesday'
        WHEN '4' THEN 'Thursday'
        WHEN '5' THEN 'Friday'
        WHEN '6' THEN 'Saturday'
    END                         AS day_of_week,
    COUNT(*)                    AS orders,
    ROUND(SUM(TotalPrice), 2)   AS revenue
FROM orders
GROUP BY strftime('%w', OrderDate)
ORDER BY revenue DESC;
