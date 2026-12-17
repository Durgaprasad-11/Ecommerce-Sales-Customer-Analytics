# E-commerce Sales & Customer Analytics

An end-to-end data analytics portfolio project using Microsoft Excel, SQL Server, and Power BI to prepare e-commerce data, investigate business questions, and present performance metrics in an interactive dashboard.

## Project Overview

This project examines sales, profit, orders, customers, products, and returns across five related datasets. It demonstrates a practical analytics workflow: data quality checks in Excel, relational analysis in SQL Server, and KPI reporting in Power BI.

## Business Objective

Help a business understand how sales and profit perform, which customers and products contribute to results, how performance changes over time, and where returns may need attention.

## Tools & Skills

- **Microsoft Excel:** data cleaning, missing-value and duplicate checks, data validation, and preparation.
- **SQL Server (SSMS):** joins, aggregations, `GROUP BY`, `HAVING`, CTEs, subqueries, and window functions.
- **Power BI:** Power Query, data modelling, table relationships, DAX measures, KPI cards, charts, and slicers.

## Dataset Structure

The project uses five related tables:

| Table | Purpose |
|---|---|
| `customers` | Customer-level information |
| `orders` | Order-level information |
| `order item` | Individual items and sales/profit values within orders |
| `products` | Product and category information |
| `returns` | Return records |

The datasets are connected for analysis through their related identifiers. Data preparation included reviewing missing values, duplicates, data types, and consistency before analysis.

## Analysis Performed

SQL queries were used to investigate business questions such as:

1. Which customers generate the most sales?
2. How do sales and profit vary across products and categories?
3. How does sales performance change over time?
4. Which products or categories have more return activity?
5. Which customers have no orders, and which products have not been sold?

The SQL work uses joins, grouped summaries, CTEs, subqueries, and ranking/window functions to answer these questions. The repository contains the query script; result-based rankings are intentionally not stated here until they are checked against query output.

## Power BI Dashboard

The Power BI report presents key performance indicators and interactive views for exploring sales, profit, orders, customers, and returns. KPI measures used in the report include:

- **Total Sales:** sum of item sales amount.
- **Total Profit:** sum of item profit amount.
- **Total Orders:** distinct count of order IDs.
- **Total Customers:** distinct count of customer IDs.
- **Total Returns:** count of return records.
- **Profit Margin:** total profit divided by total sales.

### Dashboard KPI Snapshot

The following figures are transcribed from the dashboard screenshot included in this repository. They are presented as a visual snapshot and have not been independently recalculated from the source workbook in this README:

| KPI | Value shown in dashboard |
|---|---:|
| Total Revenue / Sales | 92.80M |
| Total Profit | 27.47M |
| Total Orders | Approximately 2K |
| Total Customers | 350 |
| Total Returns | 107 |

Specific conclusions such as the highest-revenue category, top customer, best-performing month, and most common return reason are not claimed here because the corresponding query outputs have not been included for verification.

## Repository Contents

- `ecommerce_data.xlsx` — source workbook containing the project datasets.
- `ecommers project.sql` — SQL Server analysis queries.
- `ecommers_analysis.pbix` — Power BI report.
- `dashboard screenshort.png` — dashboard screenshot.
- `README.csv` — supplementary documentation file.

## How to Explore

1. Review `ecommerce_data.xlsx` to understand the source tables and data.
2. Import the datasets into SQL Server, then open and run the queries in `ecommers project.sql` using SQL Server Management Studio.
3. Open `ecommers_analysis.pbix` in Power BI Desktop to explore the report and interact with its slicers.
4. Compare the dashboard snapshot with the underlying data and SQL results when validating detailed business findings.

## Key Takeaway

This project demonstrates an end-to-end approach to turning raw e-commerce datasets into structured analysis and an interactive KPI dashboard. It showcases practical skills in data preparation, SQL querying, data modelling, DAX, and business-focused reporting.

## Author

**Kantam Durga Prasad**

- [GitHub](https://github.com/Durgaprasad-11)
- [LinkedIn](https://linkedin.com/in/durgaprasad-kantam-b0b1a040b)
