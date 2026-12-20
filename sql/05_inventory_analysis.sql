
USE amazon_vendor_analytics;

-- =====================================================
-- 05. INVENTORY ANALYSIS
-- =====================================================


-- QUERY 1: Latest inventory snapshot

SELECT
    snapshot_date,
    COUNT(DISTINCT product_id) AS total_products,
    SUM(units_on_hand) AS total_units_on_hand,
    SUM(estimated_weekly_demand) AS total_estimated_weekly_demand
FROM inventory_snapshots
WHERE snapshot_date = (
    SELECT MAX(snapshot_date)
    FROM inventory_snapshots
)
GROUP BY snapshot_date;


-- QUERY 2: Latest inventory position by product

SELECT
    i.product_id,
    p.product_name,
    p.category,
    i.snapshot_date,
    i.units_on_hand,
    i.estimated_weekly_demand,
    ROUND(
        i.units_on_hand / NULLIF(i.estimated_weekly_demand, 0),
        2
    ) AS weeks_of_inventory
FROM inventory_snapshots i
JOIN products p
    ON i.product_id = p.product_id
WHERE i.snapshot_date = (
    SELECT MAX(snapshot_date)
    FROM inventory_snapshots
)
ORDER BY weeks_of_inventory ASC;


-- QUERY 3: Inventory health classification
-- Project-defined thresholds:
-- Critical: below 1 week
-- Low: 1 to less than 2 weeks
-- Healthy: 2 weeks or more

SELECT
    inventory_health,
    COUNT(*) AS total_products
FROM (
    SELECT
        product_id,
        CASE
            WHEN estimated_weekly_demand = 0 THEN 'No Demand'
            WHEN units_on_hand / estimated_weekly_demand < 1
                THEN 'Critical'
            WHEN units_on_hand / estimated_weekly_demand < 2
                THEN 'Low'
            ELSE 'Healthy'
        END AS inventory_health
    FROM inventory_snapshots
    WHERE snapshot_date = (
        SELECT MAX(snapshot_date)
        FROM inventory_snapshots
    )
) AS inventory_status
GROUP BY inventory_health
ORDER BY total_products DESC;


-- QUERY 4: Products with critical or low inventory

SELECT
    i.product_id,
    p.product_name,
    p.category,
    i.units_on_hand,
    i.estimated_weekly_demand,
    ROUND(
        i.units_on_hand / NULLIF(i.estimated_weekly_demand, 0),
        2
    ) AS weeks_of_inventory,
    CASE
        WHEN i.estimated_weekly_demand = 0 THEN 'No Demand'
        WHEN i.units_on_hand / i.estimated_weekly_demand < 1
            THEN 'Critical'
        WHEN i.units_on_hand / i.estimated_weekly_demand < 2
            THEN 'Low'
        ELSE 'Healthy'
    END AS inventory_health
FROM inventory_snapshots i
JOIN products p
    ON i.product_id = p.product_id
WHERE i.snapshot_date = (
    SELECT MAX(snapshot_date)
    FROM inventory_snapshots
)
AND i.estimated_weekly_demand > 0
AND i.units_on_hand / i.estimated_weekly_demand < 2
ORDER BY weeks_of_inventory ASC;


-- QUERY 5: Stockout occurrences by product

SELECT
    i.product_id,
    p.product_name,
    p.category,
    COUNT(*) AS stockout_snapshots
FROM inventory_snapshots i
JOIN products p
    ON i.product_id = p.product_id
WHERE i.units_on_hand = 0
GROUP BY
    i.product_id,
    p.product_name,
    p.category
ORDER BY stockout_snapshots DESC;


-- QUERY 6: Monthly stockout trend

SELECT
    DATE_FORMAT(snapshot_date, '%Y-%m') AS inventory_month,
    COUNT(*) AS total_product_snapshots,
    SUM(
        CASE
            WHEN units_on_hand = 0 THEN 1
            ELSE 0
        END
    ) AS stockout_snapshots,
    ROUND(
        SUM(
            CASE
                WHEN units_on_hand = 0 THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS stockout_rate
FROM inventory_snapshots
GROUP BY DATE_FORMAT(snapshot_date, '%Y-%m')
ORDER BY inventory_month;


-- QUERY 7: Inventory position by product category

SELECT
    p.category,
    COUNT(DISTINCT i.product_id) AS total_products,
    SUM(i.units_on_hand) AS total_units_on_hand,
    SUM(i.estimated_weekly_demand) AS total_weekly_demand,
    ROUND(
        SUM(i.units_on_hand) /
        NULLIF(SUM(i.estimated_weekly_demand), 0),
        2
    ) AS weeks_of_inventory
FROM inventory_snapshots i
JOIN products p
    ON i.product_id = p.product_id
WHERE i.snapshot_date = (
    SELECT MAX(snapshot_date)
    FROM inventory_snapshots
)
GROUP BY p.category
ORDER BY weeks_of_inventory ASC;

