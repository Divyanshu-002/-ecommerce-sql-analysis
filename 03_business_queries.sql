USE snapdeal_db;

-- ============================================================
--  BUSINESS QUERIES — E-Commerce Sales & Seller Analysis
-- ============================================================

-- ─────────────────────────────────────────────────────────────
--  Q1: Top 5 best-selling products by quantity sold
--  Business insight: Which products to feature on homepage?
-- ─────────────────────────────────────────────────────────────
SELECT 
    p.name           AS product_name,
    p.category,
    SUM(oi.quantity) AS total_units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o   ON oi.order_id   = o.order_id
WHERE o.status = 'delivered'
GROUP BY p.product_id, p.name, p.category
ORDER BY total_units_sold DESC
LIMIT 5;

-- ─────────────────────────────────────────────────────────────
--  Q2: Total revenue by category
--  Business insight: Which categories drive most revenue?
-- ─────────────────────────────────────────────────────────────
SELECT 
    p.category,
    COUNT(DISTINCT o.order_id)              AS total_orders,
    SUM(oi.quantity * oi.unit_price)        AS total_revenue,
    ROUND(AVG(oi.unit_price), 2)            AS avg_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o   ON oi.order_id   = o.order_id
WHERE o.status != 'cancelled'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- ─────────────────────────────────────────────────────────────
--  Q3: Seller performance ranking
--  Business insight: Who are the top-performing sellers?
-- ─────────────────────────────────────────────────────────────
SELECT 
    s.seller_name,
    s.rating,
    COUNT(DISTINCT o.order_id)        AS total_orders,
    SUM(oi.quantity * oi.unit_price)  AS total_revenue,
    s.city
FROM sellers s
JOIN products p   ON s.seller_id    = p.seller_id
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o     ON oi.order_id    = o.order_id
WHERE o.status = 'delivered'
GROUP BY s.seller_id, s.seller_name, s.rating, s.city
ORDER BY total_revenue DESC;

-- ─────────────────────────────────────────────────────────────
--  Q4: Return rate by category
--  Business insight: Which categories have quality issues?
-- ─────────────────────────────────────────────────────────────
SELECT 
    p.category,
    COUNT(*)                                                          AS total_orders,
    SUM(CASE WHEN o.status = 'returned' THEN 1 ELSE 0 END)           AS total_returns,
    ROUND(
        SUM(CASE WHEN o.status = 'returned' THEN 1 ELSE 0 END) 
        * 100.0 / COUNT(*), 2
    )                                                                 AS return_rate_pct
FROM orders o
JOIN order_items oi ON o.order_id    = oi.order_id
JOIN products p     ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY return_rate_pct DESC;

-- ─────────────────────────────────────────────────────────────
--  Q5: Monthly revenue trend (2024)
--  Business insight: Is the business growing month-over-month?
-- ─────────────────────────────────────────────────────────────
SELECT 
    DATE_FORMAT(order_date, '%Y-%m')  AS month,
    COUNT(*)                          AS total_orders,
    SUM(total_amount)                 AS monthly_revenue
FROM orders
WHERE status != 'cancelled'
  AND YEAR(order_date) = 2024
GROUP BY month
ORDER BY month;

-- ─────────────────────────────────────────────────────────────
--  Q6: Customers who spent more than ₹10,000 (high-value)
--  Business insight: Identify loyal, high-spending customers
-- ─────────────────────────────────────────────────────────────
SELECT 
    c.name,
    c.city,
    COUNT(o.order_id)    AS total_orders,
    SUM(o.total_amount)  AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id, c.name, c.city
HAVING total_spent > 10000
ORDER BY total_spent DESC;

-- ─────────────────────────────────────────────────────────────
--  Q7: Cancellation rate by city
--  Business insight: Which cities have delivery/logistics issues?
-- ─────────────────────────────────────────────────────────────
SELECT 
    c.city,
    COUNT(*)                                                        AS total_orders,
    SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END)        AS cancellations,
    ROUND(
        SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    )                                                               AS cancel_rate_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city
HAVING total_orders > 1
ORDER BY cancel_rate_pct DESC;

-- ─────────────────────────────────────────────────────────────
--  Q8: Average order value per customer
--  Business insight: Track AOV — a key e-commerce KPI
-- ─────────────────────────────────────────────────────────────
SELECT 
    c.name,
    COUNT(o.order_id)              AS orders_placed,
    ROUND(AVG(o.total_amount), 2)  AS avg_order_value,
    SUM(o.total_amount)            AS total_lifetime_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id, c.name
ORDER BY avg_order_value DESC
LIMIT 10;

-- ─────────────────────────────────────────────────────────────
--  Q9: Products never ordered (dead inventory)
--  Business insight: Which products need better visibility?
-- ─────────────────────────────────────────────────────────────
SELECT 
    p.product_id,
    p.name         AS product_name,
    p.category,
    p.price,
    s.seller_name
FROM products p
JOIN sellers s ON p.seller_id = s.seller_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

-- ─────────────────────────────────────────────────────────────
--  Q10: Top 3 products per category by revenue
--  Business insight: Category-level bestseller list
-- ─────────────────────────────────────────────────────────────
SELECT category, product_name, revenue
FROM (
    SELECT 
        p.category,
        p.name                                 AS product_name,
        SUM(oi.quantity * oi.unit_price)       AS revenue,
        RANK() OVER (
            PARTITION BY p.category 
            ORDER BY SUM(oi.quantity * oi.unit_price) DESC
        ) AS rnk
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    JOIN orders o   ON oi.order_id   = o.order_id
    WHERE o.status = 'delivered'
    GROUP BY p.category, p.product_id, p.name
) ranked
WHERE rnk <= 3
ORDER BY category, revenue DESC;

-- ─────────────────────────────────────────────────────────────
--  Q11: Sellers with rating below 4 AND high return rate
--  Business insight: Sellers to warn or delist
-- ─────────────────────────────────────────────────────────────
SELECT 
    s.seller_name,
    s.rating,
    COUNT(o.order_id)                                               AS total_orders,
    SUM(CASE WHEN o.status = 'returned' THEN 1 ELSE 0 END)         AS returns,
    ROUND(
        SUM(CASE WHEN o.status = 'returned' THEN 1 ELSE 0 END) 
        * 100.0 / COUNT(o.order_id), 2
    )                                                               AS return_rate_pct
FROM sellers s
JOIN products p     ON s.seller_id    = p.seller_id
JOIN order_items oi ON p.product_id   = oi.product_id
JOIN orders o       ON oi.order_id    = o.order_id
GROUP BY s.seller_id, s.seller_name, s.rating
HAVING s.rating < 4.0 AND return_rate_pct > 10
ORDER BY return_rate_pct DESC;

-- ─────────────────────────────────────────────────────────────
--  Q12: Complete sales dashboard summary
--  Business insight: One-shot executive summary
-- ─────────────────────────────────────────────────────────────
SELECT
    (SELECT COUNT(*) FROM customers)                       AS total_customers,
    (SELECT COUNT(*) FROM sellers)                         AS total_sellers,
    (SELECT COUNT(*) FROM products)                        AS total_products,
    (SELECT COUNT(*) FROM orders)                          AS total_orders,
    (SELECT SUM(total_amount) 
     FROM orders WHERE status='delivered')                 AS total_revenue,
    (SELECT ROUND(AVG(total_amount),2) 
     FROM orders WHERE status='delivered')                 AS avg_order_value,
    (SELECT ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM orders),2)
     FROM orders WHERE status='returned')                  AS overall_return_rate_pct,
    (SELECT ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM orders),2)
     FROM orders WHERE status='cancelled')                 AS overall_cancel_rate_pct;
