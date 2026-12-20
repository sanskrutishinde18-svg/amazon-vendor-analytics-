
-- ============================================================
-- AMAZON VENDOR ANALYTICS
-- 02 - DATA QUALITY CHECKS
-- Database: amazon_vendor_analytics
-- ============================================================

USE amazon_vendor_analytics;


-- ============================================================
-- 1. ROW COUNT VALIDATION
-- ============================================================

SELECT 'vendors' AS table_name, COUNT(*) AS total_rows FROM vendors
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'returns', COUNT(*) FROM returns
UNION ALL
SELECT 'customer_feedback', COUNT(*) FROM customer_feedback
UNION ALL
SELECT 'inventory_snapshots', COUNT(*) FROM inventory_snapshots
UNION ALL
SELECT 'promotions', COUNT(*) FROM promotions
UNION ALL
SELECT 'traffic_daily', COUNT(*) FROM traffic_daily;


-- ============================================================
-- 2. MISSING VALUE CHECKS
-- Check important identifiers and relationship columns
-- ============================================================

SELECT 'vendors' AS table_name,
       SUM(vendor_id IS NULL) AS missing_values
FROM vendors

UNION ALL
SELECT 'products', SUM(product_id IS NULL) + SUM(vendor_id IS NULL)
FROM products

UNION ALL
SELECT 'orders', SUM(order_id IS NULL) + SUM(product_id IS NULL)
FROM orders

UNION ALL
SELECT 'returns', SUM(return_id IS NULL)
              + SUM(order_id IS NULL)
              + SUM(product_id IS NULL)
FROM returns

UNION ALL
SELECT 'customer_feedback', SUM(feedback_id IS NULL)
                          + SUM(product_id IS NULL)
FROM customer_feedback

UNION ALL
SELECT 'inventory_snapshots', SUM(product_id IS NULL)
FROM inventory_snapshots

UNION ALL
SELECT 'promotions', SUM(promotion_id IS NULL)
                   + SUM(product_id IS NULL)
FROM promotions

UNION ALL
SELECT 'traffic_daily', SUM(product_id IS NULL)
FROM traffic_daily;


-- ============================================================
-- 3. DUPLICATE RECORD CHECKS
-- ============================================================

-- Duplicate vendor IDs
SELECT vendor_id, COUNT(*) AS duplicate_count
FROM vendors
GROUP BY vendor_id
HAVING COUNT(*) > 1;

-- Duplicate product IDs
SELECT product_id, COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

-- Duplicate order IDs
SELECT order_id, COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Duplicate return IDs
SELECT return_id, COUNT(*) AS duplicate_count
FROM returns
GROUP BY return_id
HAVING COUNT(*) > 1;

-- Duplicate feedback IDs
SELECT feedback_id, COUNT(*) AS duplicate_count
FROM customer_feedback
GROUP BY feedback_id
HAVING COUNT(*) > 1;

-- Duplicate promotion IDs
SELECT promotion_id, COUNT(*) AS duplicate_count
FROM promotions
GROUP BY promotion_id
HAVING COUNT(*) > 1;

-- Duplicate inventory snapshot combinations
SELECT snapshot_date, product_id, COUNT(*) AS duplicate_count
FROM inventory_snapshots
GROUP BY snapshot_date, product_id
HAVING COUNT(*) > 1;

-- Duplicate traffic date and product combinations
SELECT `date`, product_id, COUNT(*) AS duplicate_count
FROM traffic_daily
GROUP BY `date`, product_id
HAVING COUNT(*) > 1;


-- ============================================================
-- 4. REFERENTIAL INTEGRITY CHECKS
-- Identify records without matching parent records
-- ============================================================

-- Products without matching vendors
SELECT p.product_id, p.vendor_id
FROM products p
LEFT JOIN vendors v
    ON p.vendor_id = v.vendor_id
WHERE v.vendor_id IS NULL;

-- Orders without matching products
SELECT o.order_id, o.product_id
FROM orders o
LEFT JOIN products p
    ON o.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Returns without matching products
SELECT r.return_id, r.product_id
FROM returns r
LEFT JOIN products p
    ON r.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Returns without matching orders
SELECT r.return_id, r.order_id
FROM returns r
LEFT JOIN orders o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Customer feedback without matching products
SELECT cf.feedback_id, cf.product_id
FROM customer_feedback cf
LEFT JOIN products p
    ON cf.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Inventory records without matching products
SELECT i.product_id
FROM inventory_snapshots i
LEFT JOIN products p
    ON i.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Promotions without matching products
SELECT pr.promotion_id, pr.product_id
FROM promotions pr
LEFT JOIN products p
    ON pr.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Traffic records without matching products
SELECT t.product_id
FROM traffic_daily t
LEFT JOIN products p
    ON t.product_id = p.product_id
WHERE p.product_id IS NULL;


-- ============================================================
-- 5. DATE DATA TYPE VALIDATION
-- ============================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'amazon_vendor_analytics'
  AND (
      (TABLE_NAME = 'orders' AND COLUMN_NAME = 'order_date')
      OR
      (TABLE_NAME = 'inventory_snapshots'
       AND COLUMN_NAME = 'snapshot_date')
      OR
      (TABLE_NAME = 'traffic_daily' AND COLUMN_NAME = 'date')
  );


-- ============================================================
-- 6. PRIMARY KEY AND FOREIGN KEY VALIDATION
-- ============================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS tc
JOIN INFORMATION_SCHEMA.KEY_COLUMN_USAGE kcu
    ON tc.CONSTRAINT_NAME = kcu.CONSTRAINT_NAME
    AND tc.TABLE_SCHEMA = kcu.TABLE_SCHEMA
    AND tc.TABLE_NAME = kcu.TABLE_NAME
WHERE tc.TABLE_SCHEMA = 'amazon_vendor_analytics'
  AND tc.CONSTRAINT_TYPE IN ('PRIMARY KEY', 'FOREIGN KEY')
ORDER BY tc.TABLE_NAME, tc.CONSTRAINT_TYPE;

