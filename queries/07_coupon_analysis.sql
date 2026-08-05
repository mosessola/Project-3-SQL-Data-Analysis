-- ============================================================
-- 07. COUPON & PROMOTION EFFECTIVENESS
-- Skill: GROUP BY, WHERE with a comparison operator, ORDER BY
-- Business question: Are coupons actually driving bigger
-- baskets, or just discounting purchases customers would have
-- made anyway?
-- ============================================================

SELECT
    COALESCE(CouponCode, 'No Coupon') AS coupon,
    COUNT(*)                          AS orders,
    ROUND(SUM(TotalPrice), 2)         AS revenue,
    ROUND(AVG(TotalPrice), 2)         AS avg_order_value
FROM orders
GROUP BY coupon
ORDER BY revenue DESC;

-- WHERE + comparison operator: high-value orders ($1,500+) only,
-- broken down by whether a coupon was used
SELECT
    CASE WHEN CouponCode IS NULL THEN 'No Coupon' ELSE 'Coupon Used' END AS coupon_flag,
    COUNT(*)                   AS high_value_orders,
    ROUND(AVG(TotalPrice), 2)  AS avg_order_value
FROM orders
WHERE TotalPrice >= 1500
GROUP BY coupon_flag
ORDER BY high_value_orders DESC;
