
USE amazon_vendor_analytics;

-- =====================================================
-- 04. PRODUCT RETURNS AND CUSTOMER FEEDBACK ANALYSIS
-- =====================================================


-- QUERY 1: Product-wise sales performance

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


-- QUERY 2: Total returns by product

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


-- QUERY 3: Product-wise order return rate

SELECT
    p.product_id,
    p.product_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id) * 100.0 /
        NULLIF(COUNT(DISTINCT o.order_id), 0),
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
ORDER BY order_return_rate DESC;


-- QUERY 4: Return reasons analysis

SELECT
    return_reason,
    COUNT(*) AS total_returns
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;


-- QUERY 5: Average customer rating by product
-- Correct column: rating_1_to_5

SELECT
    p.product_id,
    p.product_name,
    COUNT(cf.feedback_id) AS feedback_count,
    ROUND(AVG(cf.rating_1_to_5), 2) AS average_rating
FROM products p
LEFT JOIN customer_feedback cf
    ON p.product_id = cf.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY average_rating ASC;


-- QUERY 6: Products with an average rating below 3.5

SELECT
    p.product_id,
    p.product_name,
    COUNT(cf.feedback_id) AS feedback_count,
    ROUND(AVG(cf.rating_1_to_5), 2) AS average_rating
FROM products p
JOIN customer_feedback cf
    ON p.product_id = cf.product_id
GROUP BY
    p.product_id,
    p.product_name
HAVING AVG(cf.rating_1_to_5) < 3.5
ORDER BY average_rating ASC;


-- QUERY 7: Products with an order return rate above 5%

SELECT
    p.product_id,
    p.product_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id) * 100.0 /
        NULLIF(COUNT(DISTINCT o.order_id), 0),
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


-- QUERY 8: Return reasons by product

SELECT
    p.product_id,
    p.product_name,
    r.return_reason,
    COUNT(r.return_id) AS total_returns
FROM products p
JOIN returns r
    ON p.product_id = r.product_id
GROUP BY
    p.product_id,
    p.product_name,
    r.return_reason
ORDER BY
    p.product_id,
    total_returns DESC;
