# Amazon-Financial-Performance-Analysis

An end-to-end financial analytics project on a simulated Amazon sales dataset (2022–2024) — built with SQL, Excel, and a Power BI–style dashboard.

## Project Overview

This project analyzes 30,000 simulated Amazon orders across regions, product categories, and customer types to surface revenue, profitability, regional, expense, and customer insights. It's built as a complete analytics workflow:

1. **Raw data** → cleaned, validated CSV
2. **SQL** → 20 analytical queries covering KPIs, profitability, regional performance, expenses, and customer behavior
3. **Excel workbook** → raw data, pivot tables, and 5 dashboard pages
4. **Power BI setup guide** → step-by-step instructions to rebuild the dashboard in Power BI, including DAX measures

## Key Results

| Metric | Value |
|---|---|
| Total Revenue | $72.18M |
| Total Profit | $12.48M |
| Profit Margin | 17.3% |
| Total Orders | 30,000 |
| Total Expenses | $11.61M |

**Highlights:**
- **Electronics** drives the business: 64% of revenue ($46.6M) and 66% of profit ($8.26M)
- **Grocery is a loss leader**: −$619K in profit despite $1.66M in revenue — the only category operating at a net loss
- **North America** is the top region by revenue ($29.1M) and profit ($5.0M); **Middle East** is smallest
- **Prime members** generate 56.3% of revenue ($40.6M) vs. 43.7% for Non-Prime ($31.6M)
- **Marketing** is the largest expense line (40.1% of total expenses), followed by Shipping (34.9%) and Operating (25.0%)

## Repository Structure

```
├── amazon_financial_dataset.csv          # 30,000-row source dataset
├── amazon_sql_analysis.sql               # 20 SQL queries (table DDL + 5-page analysis)
├── Amazon_Financial_Dashboard.xlsx       # Excel workbook: raw data, pivots, 5 dashboard pages
├── PowerBI_Setup_Guide.md                # Step-by-step Power BI rebuild guide + DAX measures
└── README.md
```

## Dataset

`amazon_financial_dataset.csv` — 30,000 rows, no missing values, 2022-01-01 to 2024-12-31.

| Column | Description |
|---|---|
| `Order_ID` | Unique order identifier |
| `Order_Date` | Date of order |
| `Region` | Asia-Pacific, Europe, Middle East, North America |
| `Country` | 17 countries across the 4 regions |
| `Product_Category` | Books, Electronics, Fashion, Grocery, Home & Kitchen |
| `Product_Name` | Specific product |
| `Units_Sold`, `Unit_Price` | Quantity and price per unit |
| `Revenue` | `Units_Sold × Unit_Price` |
| `Cost`, `Shipping_Cost`, `Marketing_Cost`, `Operating_Expense` | Cost components |
| `Profit` | `Revenue − Cost − Shipping_Cost − Marketing_Cost − Operating_Expense` |
| `Customer_Type` | Prime / Non-Prime |

**Data quality:** all 30,000 `Order_ID`s are unique, there are no null values, and `Revenue` and `Profit` are arithmetically consistent with their component columns in every row.

> This is a simulated dataset created for analytics practice and portfolio purposes — it is not real Amazon financial data.

## How to Use This Project

**Explore in Excel:** open `Amazon_Financial_Dashboard.xlsx` — see the `Raw Data`, `Pivot Tables`, and 5 report-page sheets.

**Run the SQL:** load `amazon_financial_dataset.csv` into your database of choice, run the `CREATE TABLE` statement at the top of `amazon_sql_analysis.sql`, then run any of the 20 numbered queries.

**Rebuild in Power BI:** follow `PowerBI_Setup_Guide.md` for the full walkthrough, including the calendar table and DAX measures.

## Tools Used

- **SQL** — aggregation, window functions, subqueries
- **Excel** — pivot tables, formulas, multi-page dashboard layout
- **Power BI** (DAX) — time intelligence, calculated measures

## License

MIT — see [LICENSE](LICENSE).
