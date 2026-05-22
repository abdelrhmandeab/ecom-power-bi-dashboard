# Olist SQL and Power BI Project

This project analyzes the Olist e-commerce dataset with SQL and a Power BI report. It explores customers, orders, products, sellers, payments, delivery performance, and reviews to surface business insights and support dashboarding.

## Project Files

- `oList_SQL_Project.sql` - SQL script with exploratory queries, views, and stored procedures.
- `powerbi_project.pbix` - Power BI report file for visualization and analysis.
- `Olist Dataset/` - Raw CSV source tables used by the SQL script and report.
- `SQL Project.docx` - Supporting project document.
- `Screenshot *.png` - Report and dashboard previews.

## Dataset

The dataset folder contains the standard Olist tables:

- `olist_customers_dataset.csv`
- `olist_geolocation_dataset.csv`
- `olist_order_items_dataset.csv`
- `olist_order_payments_dataset.csv`
- `olist_order_reviews_dataset.csv`
- `olist_orders_dataset.csv`
- `olist_products_dataset.csv`
- `olist_sellers_dataset.csv`
- `product_category_name_translation.csv`

These tables can be joined to analyze orders, deliveries, revenue, customer behavior, seller performance, and product categories.

## SQL Analysis Summary

The main SQL script includes the following analysis areas:

- Unique customer count.
- Top product categories by order volume.
- Seller revenue ranking.
- Average delivery delay.
- Most used payment method.
- Monthly order count and revenue trend.
- Average review score by product category.
- Highest-spending customers.
- Order distribution by customer state.
- Seller revenue ranking by state.
- Seller performance classification using `NTILE`.

## Views

The script creates reusable views for reporting and dashboarding:

- `CustomerOrderSummary` - customer order count, total spend, and average order value.
- `SellerPerformance` - seller items sold, total revenue, and average review score.
- `ProductCategorySale` - category-level orders, items sold, and revenue.

## Stored Procedures

Two stored procedures are included for reusable reporting logic:

- `GetTop10Customer` - returns the top 10 customers by total spend.
- `GetTop5Sellers` - returns the top 5 sellers for a date range.

## How To Use

1. Load the CSV files from `Olist Dataset/` into SQL Server or your preferred database.
2. Run `oList_SQL_Project.sql` to execute the analysis queries.
3. Create the views and stored procedures from the script if you want reusable reporting objects.
4. Open `powerbi_project.pbix` to review the dashboard visuals and insights.

## Business Questions Covered

This project helps answer questions such as:

- Who are the most valuable customers?
- Which product categories generate the most revenue?
- Which sellers perform best by state and overall?
- What is the average delivery delay?
- Which payment method is most popular?
- How does revenue change over time?
- Which categories receive the best reviews?

## Notes

- The SQL script appears to target Microsoft SQL Server syntax.
- Some queries use `TOP`, `DATEDIFF`, `DATENAME`, `YEAR`, `NTILE`, views, and stored procedures.
- The project is suitable for portfolio presentation, dashboarding, and SQL practice on an e-commerce dataset.