# amazon-vendor-analytics-
End-to-end business analytics project exploring vendor performance, sales, inventory, customer feedback, returns and marketplace traffic using MySQL, Python and Power BI.
# Amazon Vendor Analytics — Business Intelligence Portfolio Project

## 1. Project Overview

Amazon Vendor Analytics is an end-to-end business intelligence portfolio project designed to analyse vendor performance, product performance, sales trends, inventory health, customer feedback, returns, promotions and website traffic.

The project uses a simulated Amazon-style vendor dataset to demonstrate how data analytics can support vendor management, operational monitoring and business decision-making.

**Project type:** Business Analytics / Business Intelligence  
**Reporting period:** 2025  
**Tools:** MySQL, Python, Power BI, Excel

## 2. Business Problem

Vendor and marketplace performance involves multiple interconnected business areas. Sales performance alone does not provide a complete picture of business health.

This project explores questions such as:

- Which vendors generate the highest recorded sales?
- How do customer ratings and returns vary across vendors?
- Which products have higher return rates?
- Which products are at risk of inventory shortages?
- How do promotions and discounts vary by type?
- Which products attract the most traffic and attributed purchases?

The objective is to transform raw operational data into meaningful insights that can support better business decisions.

## 3. Dataset Overview

The project contains eight interconnected datasets:

| Dataset | Records |
|---|---:|
| Vendors | 20 |
| Products | 120 |
| Orders | 6,000 |
| Returns | 316 |
| Customer Feedback | 1,000 |
| Inventory Snapshots | 1,560 |
| Promotions | 90 |
| Traffic Daily | 10,800 |
| **Total** | **19,906** |

The datasets cover vendor details, products, transactions, returns, customer feedback, inventory snapshots, promotions and daily traffic.

## 4. Tools and Technologies

### MySQL
- Database creation and table management.
- Data cleaning and validation.
- Primary and foreign key relationships.
- SQL joins, aggregations and subqueries.
- Common Table Expressions (CTEs).
- Window functions and business analysis queries.

### Python
- Data loading and exploration using Pandas.
- Data quality checks.
- Data transformations and analytical calculations.
- Vendor, product, customer feedback, returns, inventory and traffic analysis.
- Exporting consolidated business insights.

### Power BI
- Data modelling and relationships.
- DAX measures and calculated columns.
- KPI development.
- Interactive dashboards and data visualisations.
- Business performance reporting.

## 5. Dashboard Structure

The Power BI report contains five pages:

1. **Executive Overview** — Overall business performance, recorded sales, orders, vendors, products, returns and customer satisfaction.
2. **Vendor Performance** — Vendor-level sales, order performance, customer ratings and return patterns.
3. **Product Analysis** — Product performance, customer feedback and product return rates.
4. **Inventory Analysis** — Inventory health, stock coverage and stockout trends.
5. **Promotions & Traffic Analysis** — Promotion types, discount patterns, page views, clicks and attributed purchases.


## Power BI Dashboard Gallery

### 1. Executive Overview
![Executive Overview](power_bi/Executive_overview_png.png)

### 2. Vendor Performance
![Vendor Dashboard](power_bi/vendor_dashboard.png)

### 3. Product Analysis
![Product Analysis](power_bi/product_analysis.png)

### 4. Inventory Analysis
![Inventory Analysis](power_bi/inventory_analysis.png)

### 5. Promotions and Traffic Analysis
![Promotions and Traffic Analysis](power_bi/promotion_traffic_analysis.png)

**Interactive Dashboard:** [Download the Power BI file](power_bi/Amazon_Vendor_Analytics.pbix)


## 6. Key Business Findings

- Total recorded sales were approximately 357.53K across 6,000 orders.
- Playwell Toys generated the highest recorded vendor sales at 28,292.17.
- Average order value was 59.59.
- Overall average customer rating was 3.52 out of 5.
- Overall order return rate was 5.27%.
- April 2025 recorded the highest monthly sales at 31,768.66.
- The latest inventory snapshot showed 97 healthy, 12 critical and 11 low-inventory products.
- Total recorded page views were 2,045,344, with 434,230 clicks.

## 7. Business Recommendations

Based on the analysis:

- Investigate vendors and products with relatively high return rates.
- Review customer feedback to identify possible product quality or expectation issues.
- Monitor products with critical inventory coverage to reduce potential stockout risks.
- Examine high-traffic products with relatively low attributed purchases for possible conversion improvements.
- Continue monitoring vendor performance using sales, customer satisfaction and operational indicators together.

These are investigation priorities rather than proven causes or guaranteed outcomes.

## 8. Important Analytical Limitations

- The dataset is simulated and does not represent actual Amazon internal business data.
- Recorded sales are based on the supplied `gross_sales` field; its precise discount treatment has not been independently established.
- Promotion records do not establish direct transaction-level promotional attribution, so observed differences should not be interpreted as causal promotional impact.
- Inventory health thresholds are project-defined analytical classifications, not official Amazon policies.
- December 2025 inventory observations cover data through 24 December.

## 9. Project Outcome

This project demonstrates an end-to-end business analytics workflow, from relational database preparation and SQL analysis through Python-based exploration and Power BI reporting.

It showcases the application of analytical techniques to business questions involving vendor management, marketplace performance, inventory monitoring and customer experience.

**Disclaimer:** This is an independent educational portfolio project inspired by Amazon Vendor Services. It is not affiliated with or endorsed by Amazon.
