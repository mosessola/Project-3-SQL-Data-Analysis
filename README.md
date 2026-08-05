# Project-3-SQL-Data-Analysis
DecodeLabs Data Analytics Internship | Batch 2026
Goal

Use SQL to extract business insights from the same e-commerce order dataset analyzed in Project 2 (EDA) — this time through structured queries instead of pandas/Python, to demonstrate SQL fundamentals: SELECT, WHERE, ORDER BY, GROUP BY, HAVING, and aggregations (COUNT, SUM, AVG).

Dataset

Dataset_for_Data_Analytics_CLEANED.xlsx (1,200 orders, Jan 2023 – Jun 2025) was loaded into a local SQLite database at data/orders.db, table orders, with columns: OrderID, OrderDate, CustomerID, Product, Quantity, UnitPrice, ShippingAddress, PaymentMethod, OrderStatus, TrackingNumber, ItemsInCart, CouponCode, ReferralSource, TotalPrice.

Project Structure
data/orders.db          SQLite database (source of truth for all queries)
queries/                10 .sql files, one business question per file
scripts/run_queries.py  Executes every .sql file and writes results to outputs/
outputs/                .txt (readable, all statements) + .csv (last result set) per query file
How to reproduce
bash
pip install sqlparse
python scripts/run_queries.py
Query Files & Skills Demonstrated
File	Business Question	SQL Skills
01_explore_schema.sql	What does the raw data look like?	SELECT *, DISTINCT, LIMIT
02_sales_overview.sql	Overall business size/health?	COUNT, SUM, AVG
03_product_performance.sql	Which products drive revenue?	GROUP BY, ORDER BY, subquery for % of total
04_customer_analysis.sql	Top customers; who repeats?	GROUP BY, HAVING, ORDER BY
05_payment_method_analysis.sql	Payment channel mix	GROUP BY, ORDER BY
06_order_status_analysis.sql	Revenue at risk from failed orders	WHERE ... IN, CASE WHEN, GROUP BY
07_coupon_analysis.sql	Are coupons earning their discount?	WHERE, COALESCE, CASE WHEN
08_referral_analysis.sql	Best acquisition channels	GROUP BY, ORDER BY
09_time_series_analysis.sql	Monthly & day-of-week trends	GROUP BY on derived date, strftime
10_high_value_orders.sql	Biggest single transactions	WHERE comparisons, LIKE, ORDER BY, LIMIT
Key Findings (cross-checked against Project 2's EDA — numbers match exactly)
1,200 orders / $1,264,761.96 revenue across 1,189 unique customers, average order value $1,053.97.
Repeat-purchase rate is 0.93% (11 of 1,189 customers) — the single biggest lever for revenue growth is retention, not acquisition.
41.4% of orders end in Cancelled or Returned status, tying up roughly $519,674 in revenue that never converts.
Product mix, payment methods, and referral sources are all evenly split (no single "hero" — see 03, 05, 08), so there's no concentration risk but also no clear channel to double down on.
Coupon users have only a ~1.4% higher average order value than non-coupon users (07) — current promotions aren't clearly driving bigger baskets.
Revenue has no consistent seasonal trend (09) — Sunday is the strongest day of week, Wednesday the weakest.
Notes on the "Alias Trap"

Per the Project 3 brief, SQL's logical execution order is FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY. That's why every query here that needs to filter on an aggregate (e.g. "customers with more than 1 order") uses HAVING, not WHERE — at the point WHERE runs, the aggregated value doesn't exist yet. ORDER BY runs last, so it's free to reference column aliases defined in SELECT.
