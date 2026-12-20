
-- ============================================================
-- AMAZON VENDOR ANALYTICS
-- 03 - VENDOR PERFORMANCE ANALYSIS
-- ============================================================

USE amazon_vendor_analytics;


-- ============================================================
-- 1. TOTAL RECORDED SALES BY VENDOR
-- ============================================================

SELECT
    v.vendor_id,
    v.vendor_name,
    ROUND(SUM(o.gross_sales), 2) AS total_recorded_sales
FROM vendors v
JOIN products p
    ON v.vendor_id = p.vendor_id
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY
    v.vendor_id,
    v.vendor_name
ORDER BY total_recorded_sales DESC;


-- ============================================================
-- 2. RANK VENDORS BY RECORDED SALES
-- ============================================================

SELECT
    vendor_name,
    total_recorded_sales,
    RANK() OVER (
        ORDER BY total_recorded_sales DESC
    ) AS sales_rank
FROM (
    SELECT
        v.vendor_name,
        SUM(o.gross_sales) AS total_recorded_sales
    FROM vendors v
    JOIN products p
        ON v.vendor_id = p.vendor_id
    JOIN orders o
        ON p.product_id = o.product_id
    GROUP BY v.vendor_id, v.vendor_name
) AS vendor_sales;


-- ============================================================
-- 3. TOTAL ORDERS BY VENDOR
-- ============================================================

SELECT
    v.vendor_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM vendors v
JOIN products p
    ON v.vendor_id = p.vendor_id
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY v.vendor_id, v.vendor_name
ORDER BY total_orders DESC;


-- ============================================================
-- 4. AVERAGE ORDER VALUE BY VENDOR
-- ============================================================

SELECT
    v.vendor_name,
    ROUND(
        SUM(o.gross_sales) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM vendors v
JOIN products p
    ON v.vendor_id = p.vendor_id
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY v.vendor_id, v.vendor_name
ORDER BY average_order_value DESC;


-- ============================================================
-- 5. VENDORS WITH RECORDED SALES ABOVE 20,000
-- ============================================================

SELECT
    v.vendor_name,
    ROUND(SUM(o.gross_sales), 2) AS total_recorded_sales
FROM vendors v
JOIN products p
    ON v.vendor_id = p.vendor_id
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY v.vendor_id, v.vendor_name
HAVING SUM(o.gross_sales) > 20000
ORDER BY total_recorded_sales DESC;


-- ============================================================
-- 6. HIGHEST AND LOWEST AOV
-- ============================================================

SELECT
    v.vendor_name,
    ROUND(
        SUM(o.gross_sales) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM vendors v
JOIN products p
    ON v.vendor_id = p.vendor_id
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY v.vendor_id, v.vendor_name
ORDER BY average_order_value DESC;

