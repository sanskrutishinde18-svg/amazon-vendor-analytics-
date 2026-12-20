
USE amazon_vendor_analytics;

-- =====================================================
-- 06. PROMOTIONS AND TRAFFIC ANALYSIS
-- =====================================================


-- QUERY 1: Overall promotion performance

SELECT
    COUNT(*) AS total_promotions,
    ROUND(AVG(discount_pct), 2) AS average_discount_pct,
    MAX(discount_pct) AS maximum_discount_pct,
    MIN(discount_pct) AS minimum_discount_pct
FROM promotions;


-- QUERY 2: Promotions by promotion type

SELECT
    promotion_type,
    COUNT(*) AS total_promotions,
    ROUND(AVG(discount_pct), 2) AS average_discount_pct
FROM promotions
GROUP BY promotion_type
ORDER BY total_promotions DESC;


-- QUERY 3: Promotion performance by product category

SELECT
    p.category,
    COUNT(pr.promotion_id) AS total_promotions,
    ROUND(AVG(pr.discount_pct), 2) AS average_discount_pct
FROM promotions pr
JOIN products p
    ON pr.product_id = p.product_id
GROUP BY p.category
ORDER BY total_promotions DESC;


-- QUERY 4: Overall website traffic performance

SELECT
    SUM(detail_page_views) AS total_page_views,
    SUM(clicks) AS total_clicks,
    SUM(attributed_purchases) AS total_attributed_purchases,
    ROUND(
        SUM(clicks) * 100.0 /
        NULLIF(SUM(detail_page_views), 0),
        2
    ) AS click_through_rate_pct,
    ROUND(
        SUM(attributed_purchases) * 100.0 /
        NULLIF(SUM(clicks), 0),
        2
    ) AS click_to_purchase_conversion_pct,
    ROUND(
        SUM(attributed_purchases) * 100.0 /
        NULLIF(SUM(detail_page_views), 0),
        2
    ) AS page_view_to_purchase_rate_pct
FROM traffic_daily;


-- QUERY 5: Monthly traffic performance

SELECT
    DATE_FORMAT(`date`, '%Y-%m') AS traffic_month,
    SUM(detail_page_views) AS total_page_views,
    SUM(clicks) AS total_clicks,
    SUM(attributed_purchases) AS total_attributed_purchases,
    ROUND(
        SUM(clicks) * 100.0 /
        NULLIF(SUM(detail_page_views), 0),
        2
    ) AS click_through_rate_pct,
    ROUND(
        SUM(attributed_purchases) * 100.0 /
        NULLIF(SUM(clicks), 0),
        2
    ) AS click_to_purchase_conversion_pct
FROM traffic_daily
GROUP BY DATE_FORMAT(`date`, '%Y-%m')
ORDER BY traffic_month;


-- QUERY 6: Traffic performance by product category

SELECT
    p.category,
    SUM(t.detail_page_views) AS total_page_views,
    SUM(t.clicks) AS total_clicks,
    SUM(t.attributed_purchases) AS total_attributed_purchases,
    ROUND(
        SUM(t.clicks) * 100.0 /
        NULLIF(SUM(t.detail_page_views), 0),
        2
    ) AS click_through_rate_pct,
    ROUND(
        SUM(t.attributed_purchases) * 100.0 /
        NULLIF(SUM(t.clicks), 0),
        2
    ) AS click_to_purchase_conversion_pct
FROM traffic_daily t
JOIN products p
    ON t.product_id = p.product_id
GROUP BY p.category
ORDER BY total_page_views DESC;


-- QUERY 7: Top 10 products by page views

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(t.detail_page_views) AS total_page_views,
    SUM(t.clicks) AS total_clicks,
    SUM(t.attributed_purchases) AS total_attributed_purchases,
    ROUND(
        SUM(t.clicks) * 100.0 /
        NULLIF(SUM(t.detail_page_views), 0),
        2
    ) AS click_through_rate_pct
FROM traffic_daily t
JOIN products p
    ON t.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_page_views DESC
LIMIT 10;


-- QUERY 8: Product-wise click-to-purchase conversion

SELECT
    p.product_id,
    p.product_name,
    SUM(t.clicks) AS total_clicks,
    SUM(t.attributed_purchases) AS total_attributed_purchases,
    ROUND(
        SUM(t.attributed_purchases) * 100.0 /
        NULLIF(SUM(t.clicks), 0),
        2
    ) AS click_to_purchase_conversion_pct
FROM traffic_daily t
JOIN products p
    ON t.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY click_to_purchase_conversion_pct DESC;

