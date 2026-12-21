# TheLook eCommerce – Sales & Inventory Analysis

## Project Overview

This project focuses on analyzing sales performance and inventory management using the TheLook eCommerce dataset available in Google BigQuery.

The main objective is to evaluate sales, profitability, and inventory performance together, identify potential business risks, and provide data-driven insights through an interactive Power BI dashboard.

## Business Objectives

- Analyze revenue, costs, gross profit, and gross margin.
- Evaluate sales performance across products and categories.
- Monitor inventory levels, stock aging, and inventory risks.
- Understand customer purchasing behavior and return rates.
- Identify opportunities to improve inventory management while protecting profitability.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Google BigQuery | Data exploration and SQL queries |
| SQL | Data analysis and validation |
| Power BI | Data modeling and dashboard development |
| Power Query | Data cleaning and transformation |
| DAX | KPI calculations and measures |
| GitHub Desktop | Version control |

## Dataset

The project uses the following tables from the `theLook_eCommerce` dataset:

- `orders`
- `order_items`
- `products`
- `inventory_items`
- `users`

The analysis focuses on sales and inventory performance. Event-level behavioral data is outside the scope of this project.

## Data Preparation

The following preparation steps were performed:

- Reviewed table structures and data types.
- Checked primary key uniqueness.
- Examined missing values.
- Replaced missing brand values with `Unknown`.
- Excluded two records with missing product names from the analysis.
- Cleaned and transformed data using Power Query.

## Data Model

The Power BI model connects the main business tables through their relevant keys:

- `orders` → `order_items`
- `products` → `order_items`
- `products` → `inventory_items`

The model uses single-direction filtering to maintain a clear relationship structure.

## Business Rules

Revenue calculations include the following order item statuses:

- Shipped
- Complete
- Processing

Cancelled and Returned items are excluded from revenue. Returned items are monitored separately.

## Key Performance Indicators

### Sales Performance
- Total Revenue
- Total Cost
- Gross Profit
- Gross Margin %
- Valid Orders
- Units Sold
- Average Order Value (AOV)
- Return Rate

### Inventory Performance
- Inventory Value
- Aged Stock Value
- Average Stock Age
- Inventory Turnover
- Sell-through

## Dashboard Pages

The Power BI report includes:

1. **Sales Analysis:** Revenue, profitability, sales trends, and product/category performance.
2. **Inventory Analysis:** Stock levels, inventory value, aging, and inventory performance.
3. **Presentation:** Consolidated business insights and key indicators.

## Key Takeaway

This project demonstrates how sales and inventory data can be combined to support business decisions. It highlights the importance of monitoring profitability alongside inventory aging and using targeted actions to improve stock management.

## Project Files

- `PowerBI/`: Interactive Power BI report (.pbix)
- `SQL/`: SQL queries used during data exploration and analysis
- `Presentation_Notes/`: Project presentation notes

## How to Use

1. Download the `.pbix` file from the `PowerBI` folder.
2. Open it using Microsoft Power BI Desktop.
3. If prompted, configure the required BigQuery connection and credentials.
