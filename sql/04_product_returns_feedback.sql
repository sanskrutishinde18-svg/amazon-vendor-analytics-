
-- ============================================================
-- AMAZON VENDOR ANALYTICS
-- 04 - PRODUCT RETURNS & CUSTOMER FEEDBACK
-- ============================================================

USE amazon_vendor_analytics;


-- ============================================================
-- 1. PRODUCT-WISE SALES PERFORMANCE
-- ============================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(o.gross_sales), 2) AS total_recorded_sales
FROM products p
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_recorded_sales DESC;


-- ============================================================
-- 2. PRODUCT RETURN COUNTS
-- ============================================================

SELECT
    p.product_id,
    p.product_name,
    COUNT(r.return_id) AS total_returns
FROM products p
LEFT JOIN returns r
    ON p.product_id = r.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_returns DESC;


-- ============================================================
-- 3. PRODUCT-WISE ORDER RETURN RATE
-- ============================================================

SELECT
    p.product_id,
    p.product_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id) * 100.0
        / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS order_return_rate
FROM products p
LEFT JOIN orders o
    ON p.product_id = o.product_id
LEFT JOIN returns r
    ON o.order_id = r.order_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY order_return_rate DESC;


-- ============================================================
-- 4. RETURN REASONS ANALYSIS
-- ============================================================

SELECT
    return_reason,
    COUNT(*) AS total_returns
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;


-- ============================================================
-- 5. AVERAGE CUSTOMER RATING BY PRODUCT
-- ============================================================

SELECT
    p.product_id,
    p.product_name,
    COUNT(cf.feedback_id) AS feedback_count,
    ROUND(AVG(cf.rating), 2) AS average_rating
FROM products p
LEFT JOIN customer_feedback cf
    ON p.product_id = cf.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY average_rating ASC;


-- ============================================================
-- 6. PRODUCTS WITH LOW CUSTOMER RATINGS
-- ============================================================

SELECT
    p.product_id,
    p.product_name,
    COUNT(cf.feedback_id) AS feedback_count,
    ROUND(AVG(cf.rating), 2) AS average_rating
FROM products p
JOIN customer_feedback cf
    ON p.product_id = cf.product_id
GROUP BY
    p.product_id,
    p.product_name
HAVING AVG(cf.rating) < 3.5
ORDER BY average_rating ASC;


-- ============================================================
-- 7. PRODUCTS WITH HIGH RETURN RATES
-- ============================================================

SELECT
    p.product_id,
    p.product_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id) * 100.0
        / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS order_return_rate
FROM products p
JOIN orders o
    ON p.product_id = o.product_id
LEFT JOIN returns r
    ON o.order_id = r.order_id
GROUP BY
    p.product_id,
    p.product_name
HAVING order_return_rate > 5
ORDER BY order_return_rate DESC;


-- ============================================================
-- 8. RETURN REASONS BY PRODUCT
-- ============================================================

SELECT
    p.product_name,
    r.return_reason,
    COUNT(*) AS total_returns
FROM returns r
JOIN products p
    ON r.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name,
    r.return_reason
ORDER BY
    p.product_name,
    total_returns DESC;

