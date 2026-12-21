# E-commerce MIS Report and Dashboard (Excel)

An Excel MIS report built from the same data as my [E-commerce Profit Leak Analysis](https://github.com/prithvi-chouhan/ecommerce-profit-leak-analysis) project. It shows sales, profit, loss rows and target achievement in one workbook, with a dashboard, a pivot table with a slicer, and a category lookup.

![Excel dashboard](excel_dashboard.png)

## Problem

A manager needs one report that answers: how much did we sell, how much profit did we make, where are we losing money, and are we meeting our monthly category targets?

## Data

- Source: public Kaggle practice dataset (`benroshan/ecommerce-data`), cleaned in my Pandas project.
- Order data: 1,500 order lines (500 orders), 3 categories.
- Target data: 36 rows (3 categories x 12 months, Apr-2018 to Mar-2019).

## What is in the workbook

| Sheet | What it does |
|---|---|
| **Data** | Order lines as an Excel Table named `sales`. I added a `Month` column with `=DATE(YEAR(...), MONTH(...), 1)` to match the target months. |
| **Summary** | Category-wise Total Sales, Total Profit, Margin %, Loss Rows, Total Target and Achieved % using `SUMIFS` and `COUNTIFS`, with a Total row. |
| **Target** | Target table (`targets`) with Actual Sales (a two-condition `SUMIFS` on category and month), Achieved % and red/green conditional formatting. |
| **Pivot** | Pivot table of Sales and Profit by Category with a State slicer. |
| **Dashboard** | 4 KPI cards, 3 charts (Net Profit by Category, Sales vs Target by Category, Net Profit by Month) and a category lookup using a dropdown and `XLOOKUP`. |

## Key findings

- Total sales **Rs 431,502**, total profit **Rs 23,955**, overall margin about 5.6%.
- **503 of 1,500** order lines (33.5%) are loss-making.
- Target achieved overall: **98.99%**.
- By category: Electronics **128.1%** of target, Furniture **95.7%**, Clothing **79.9%**.
- **20 of 36** category-months missed their target.
- April to September are loss months overall. October to March are profitable, and November is the best month (Rs 11,619).
- Furniture has the thinnest margin (about 1.8%), compared with Clothing (8.0%) and Electronics (6.3%).

## Scenario: Reducing the Tables loss (WhatIf tab)

Tables is the largest loss-making sub-category (net Rs -4,011).
The WhatIf tab lets the user change one assumption (loss reduction %)
and see the effect on net profit.

At an assumed 25% reduction:
- Profit gain: Rs 1,002.75
- Net profit: Rs 23,955 -> Rs 24,957.75 (+4.19%)

This is an illustrative scenario, not a forecast. The dataset has no
discount, unit cost or shipping columns, so the reason for the Tables
loss is not known and the 25% is an assumption.

## Verification

All totals match my Pandas, SQL and Power BI results from the main project: Total Sales 431,502, Total Profit 23,955 and 503 loss rows. The 12 monthly profit values add up to 23,955.

## Excel features used

`SUMIFS`, `COUNTIFS`, `XLOOKUP`, `DATE`, `EDATE`, Excel Tables with structured references, Pivot Table and slicer, Data Validation (dropdown), conditional formatting and charts.

## How I used AI

I used an AI assistant (Claude) like a tutor: it gave me the steps one by one and corrected my mistakes. For example, it caught my reversed Achieved % formula (Target / Sales instead of Sales / Target) and a Month mismatch that made Actual Sales show 0. I typed and tested the formulas myself, and checked every total against my Pandas results. Some formulas, such as the two-condition `SUMIFS`, were shown to me first and then explained.

## Limitations

- Built in Excel for the web, so no macros or VBA, and I did not use Power Query.
- Helper tables for the charts sit on the Dashboard sheet.
- The data is a public Kaggle practice dataset, not real company data.



## Files

- `ecommerce_mis_dashboard.xlsx`: the workbook
- `excel_dashboard.png`: dashboard screenshot
- `README.md`: this file

## Author

Prithvi Chouhan, BCA, University of Kota
[LinkedIn](https://www.linkedin.com/in/prithvi-chouhan) | [GitHub](https://github.com/prithvi-chouhan)
