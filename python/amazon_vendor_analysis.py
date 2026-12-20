
# ==========================================
# FINAL BUSINESS INSIGHTS
# ==========================================

business_insights = []

# 1. SALES INSIGHTS

business_insights.append({
    "area": "Sales",
    "finding": f"{category_revenue.idxmax()} generated the highest category sales",
    "metric": round(float(category_revenue.max()), 2),
    "unit": "Sales"
})

business_insights.append({
    "area": "Sales",
    "finding": f"{category_revenue_per_unit.idxmax()} had the highest average revenue per unit",
    "metric": round(float(category_revenue_per_unit.max()), 2),
    "unit": "Revenue per unit"
})


# 2. VENDOR AND CUSTOMER INSIGHTS

business_insights.append({
    "area": "Vendors",
    "finding": f"{vendor_revenue.idxmax()} recorded the highest vendor sales",
    "metric": round(float(vendor_revenue.max()), 2),
    "unit": "Sales"
})

business_insights.append({
    "area": "Customer Feedback",
    "finding": "Playwell Toys average customer rating",
    "metric": round(float(vendor_ratings.loc["Playwell Toys", "mean"]), 2),
    "unit": "Rating out of 5"
})

business_insights.append({
    "area": "Returns",
    "finding": "LittleOrbit Toys order return rate",
    "metric": round(float(vendor_return_rate.loc["LittleOrbit Toys"]), 2),
    "unit": "Percentage"
})


# 3. PRODUCT INVESTIGATION

business_insights.append({
    "area": "Product Investigation",
    "finding": "P0060 order return rate",
    "metric": round(float(product_return_summary.loc["P0060", "return_rate"]), 2),
    "unit": "Percentage"
})


# 4. INVENTORY INSIGHTS

low_critical_percentage = (
    inventory_df["inventory_status"]
    .isin(["Low", "Critical"])
    .mean() * 100
)

healthy_percentage = (
    inventory_df["inventory_status"]
    .eq("Healthy")
    .mean() * 100
)

highest_stockout_warehouse = (
    warehouse_stockout_analysis["stockout_percentage"].idxmax()
)

highest_stockout_percentage = (
    warehouse_stockout_analysis.loc[
        highest_stockout_warehouse,
        "stockout_percentage"
    ]
)

business_insights.extend([
    {
        "area": "Inventory",
        "finding": "Inventory snapshots classified as Low or Critical",
        "metric": round(float(low_critical_percentage), 2),
        "unit": "Percentage"
    },
    {
        "area": "Inventory",
        "finding": f"{highest_stockout_warehouse} had the highest stockout rate",
        "metric": round(float(highest_stockout_percentage), 2),
        "unit": "Percentage"
    },
    {
        "area": "Inventory",
        "finding": "Healthy inventory snapshots",
        "metric": round(float(healthy_percentage), 2),
        "unit": "Percentage"
    }
])


# 5. PROMOTION INSIGHTS

promotion_type_counts = promotions_df["promotion_type"].value_counts()

average_discount_by_type = (
    promotions_df.groupby("promotion_type")["discount_pct"].mean()
)

highest_discount_type = average_discount_by_type.idxmax()
highest_average_discount = average_discount_by_type.max()

overall_average_discount = promotions_df["discount_pct"].mean()

business_insights.extend([
    {
        "area": "Promotions",
        "finding": f"{promotion_type_counts.idxmax()} was the most common promotion type",
        "metric": int(promotion_type_counts.max()),
        "unit": "Promotions"
    },
    {
        "area": "Promotions",
        "finding": f"{highest_discount_type} promotions had the highest average discount",
        "metric": round(float(highest_average_discount), 2),
        "unit": "Percentage"
    },
    {
        "area": "Promotions",
        "finding": "Overall average promotion discount",
        "metric": round(float(overall_average_discount), 2),
        "unit": "Percentage"
    }
])


# 6. TRAFFIC INSIGHTS

valid_conversion_products = lowest_conversion_products.dropna(
    subset=["conversion_rate"]
)

if not valid_conversion_products.empty:

    lowest_conversion_product = valid_conversion_products.index[0]

    lowest_conversion_rate = (
        valid_conversion_products.iloc[0]["conversion_rate"]
    )

    business_insights.append({
        "area": "Traffic",
        "finding": f"{lowest_conversion_product} had the lowest product conversion rate",
        "metric": round(float(lowest_conversion_rate), 2),
        "unit": "Percentage"
    })

business_insights.extend([
    {
        "area": "Traffic",
        "finding": "Overall click-through rate",
        "metric": round(float(ctr), 2),
        "unit": "Percentage"
    },
    {
        "area": "Traffic",
        "finding": "Overall purchase conversion rate from clicks",
        "metric": round(float(conversion_rate), 2),
        "unit": "Percentage"
    }
])


# ==========================================
# CREATE FINAL INSIGHTS DATAFRAME
# ==========================================

final_insights_df = pd.DataFrame(business_insights)

print("\nFINAL AMAZON VENDOR BUSINESS INSIGHTS")
print(final_insights_df.to_string(index=False))

print("\nTotal business findings:", len(final_insights_df))


# ==========================================
# EXPORT FINAL CSV
# ==========================================

output_file = OUTPUT_DIR / "amazon_vendor_business_insights.csv"

final_insights_df.to_csv(output_file, index=False)

print(f"\nBusiness insights saved successfully: {output_file}")


# ==========================================
# VALIDATE EXPORTED CSV
# ==========================================

validation_df = pd.read_csv(output_file)

print("\nCSV VALIDATION")
print("Rows:", validation_df.shape[0])
print("Columns:", validation_df.shape[1])

print("\nMissing values:")
print(validation_df.isnull().sum())

print("\nDuplicate rows:", validation_df.duplicated().sum())

print("\nFinal CSV validation completed successfully!")

