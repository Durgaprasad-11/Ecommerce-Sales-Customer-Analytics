# E-commerce Sales & Customer Analytics

An end-to-end data analytics project using Excel, SQL Server, and Power BI to clean, analyze, and visualize e-commerce sales and customer data.

## Project Overview
This project explores sales performance, customer behavior, product performance, and returns across five related datasets: customers, orders, order items, products, and returns. The workflow moves from data cleaning and validation in Excel to SQL-based analysis and an interactive Power BI dashboard.

## Tools & Technologies
- Microsoft Excel — data cleaning, validation, duplicate and missing-value checks
- SQL Server — joins, aggregations, GROUP BY, HAVING, CTEs, subqueries, and window functions
- Power BI — data modelling, relationships, DAX measures, KPI cards, charts, and slicers

## Project Workflow
1. Data preparation: reviewed five datasets for missing values, duplicates, data types, and consistency using Excel.
2. SQL analysis: queried the related tables to investigate customer, product, sales, and returns performance.
3. Dashboard development: connected the prepared data in Power BI, created relationships and DAX measures, and built an interactive dashboard.

## Dashboard Metrics
The dashboard is designed to monitor total sales, total profit, orders, customers, and returns, with charts and slicers for exploring performance.

## Dashboard KPI Snapshot
The following values are displayed on the dashboard screenshot (`dashboard screenshort.png`) and have not been independently recalculated from source data:

- Total Revenue: 92.80M
- Total Profit: 27.47M
- Total Orders: approximately 2K
- Total Customers: 350
- Total Returns: 107

> Note: Which category is highest, top customer, best month, and most common return reason are not reported until SQL result outputs are checked.

## Business Questions Explored
- Which customers contribute the most sales?
- How does sales and profit performance vary by product and category?
- How do sales trends change over time?
- Which products or categories have higher returns?
- What do customer and order patterns reveal about business performance?

## Repository Contents
- ecommerce_data.xlsx — Excel dataset with the source data
- ecommers project.sql — SQL script for analysis queries
- ecommers_analysis.pbix — Power BI report file
- dashboard screenshort.png — dashboard screenshot
- README.csv — additional documentation file

## How to Explore
1. Review the Excel workbook to understand the source datasets and cleaning checks.
2. Open the SQL script in SQL Server Management Studio and run the analysis queries against the imported tables.
3. Open the `.pbix` file in Power BI Desktop to explore the dashboard and interact with its slicers.

## Notes
This is a portfolio project demonstrating an end-to-end analytics workflow.

## Author
Kantam Durga Prasad

- LinkedIn: https://www.linkedin.com/in/durgaprasad-kantam-b0b1a040b/
- GitHub: https://github.com/Durgaprasad-11
