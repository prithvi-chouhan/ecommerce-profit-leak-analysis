# E-commerce Profit Leak Analysis

Where does an online store lose money? This project analyses 1,500 order lines to find the loss-making products, states and months, and compares sales against monthly category targets.

![Dashboard](dashboard.png)

## Problem
A store can look profitable overall and still leak money in parts of the business. The goal is to find where the loss comes from and what to look at first.

## Dataset
- Public Kaggle dataset: [`benroshan/ecommerce-data`](https://www.kaggle.com/datasets/benroshan/ecommerce-data) (FY 2018-19, practice data, not a real company's records)
- `List of Orders` (560 rows, 60 fully blank, 500 real orders), `Order Details` (1,500 order lines), `Sales target` (36 rows: 3 categories x 12 months)

## Cleaning and preparation (Python, Pandas)
- Dropped 60 fully blank rows from the orders table
- Merged orders and order details on `Order ID` (inner join): 1,500 rows, 10 columns
- Flagged loss-making rows (`Profit < 0`) and built category, sub-category, state and month summaries
- Joined sales with targets on category + month (two-key merge)
- Saved the cleaned files: `ecommerce_clean.csv`, `sales_target.csv`

## Key findings
- **503 of 1,500 order lines (33.5%) are loss-making**, a total loss of **Rs 44,236**. Net profit is Rs 23,955, so losses wipe out about 65% of the gross profit (Rs 68,191).
- Only **two sub-categories have a net loss: Tables (Rs -4,011) and Electronic Games (Rs -1,236)**.
- **Madhya Pradesh and Maharashtra** have the most loss (about 42% of the total loss amount).
- **April to September are net-loss months**; October to March are profitable (November is the best month, Rs 11,619).
- Against targets, total sales are about **99%** of target. Electronics beat it (128.1%), Furniture is at 95.7% and Clothing at 79.9%. 20 of 36 category-months missed the target.

## Recommendation
Review pricing and discounts on Tables and Electronic Games, and investigate why margins fall between April and September.

## Verification
Key numbers (loss rows, total loss, net profit by category) were calculated in **Pandas, SQL and Power BI** and matched across all three.

## Tools
Python (Pandas, Matplotlib), SQL (SQLite), Power BI (DAX measures, data model with a one-to-many relationship)

## Power BI dashboard
- KPI cards: Total Loss, Loss Rows %, Total Profit, Achieved %, Avg Loss per Loss Row
- Net Profit by Category, Target Achieved % by Category, Bottom 5 Sub-Categories by Profit, Net Profit by Month, Top 5 States by Loss
- Category slicer filters the whole page

## How to run
1. Download the dataset from Kaggle (link above)
2. Open the notebook and run the setup cell, then the analysis cells
3. Run `ecommerce_queries.sql` on the `ecommerce_clean` data (6 queries)
4. Open `ecommerce_dashboard.pbix` in Power BI Desktop

## Files
| File | What it is |
|---|---|
| `ecommerce_analysis.ipynb` | Pandas cleaning and analysis |
| `ecommerce_queries.sql` | 6 SQL queries |
| `ecommerce_clean.csv`, `sales_target.csv` | Cleaned data |
| `ecommerce_dashboard.pbix` | Power BI dashboard |
| `dashboard.png` | Dashboard screenshot |

## How I used AI
I wrote the Pandas, SQL and DAX code myself. I used an AI assistant (Claude) like a tutor: it gave me the analysis tasks step by step, corrected my small mistakes, and drafted insights from my summary tables. I checked every number myself in Pandas, SQL and Power BI before using it. AI is a helper here; no AI model runs inside this project.

| # | What AI said | What I checked | Result |
|---|---|---|---|
| 1 | Electronics is the loss-making category | Net profit by category in Pandas | **AI was wrong.** Electronics is profitable (+Rs 10,494); its loss rows are offset by profit rows |
| 2 | Saree is a profit leak | Sub-category net profit | **AI was wrong.** Saree is +Rs 352, a thin margin, not a loss |
| 3 | From my category and sub-category summary tables: Furniture has a 1.8% margin vs 8.0% for Clothing; Tables removed about 64% of Furniture's profit; top 3 sub-categories give about 60% of net profit | Recalculated the margins in Pandas; summed Furniture's four sub-categories (Rs 2,298) | **Matched**, so I kept these insights |
| 4 | Same AI insights covered only the summary tables I gave it | Compared with my own 7 findings | AI missed state, month and target analysis, because it did not see that data |

## Limitations
The dataset is small and public. The reason for the low Clothing sales in July 2018 is not known from the data.

## Author
Prithvi Chouhan | [GitHub](https://github.com/prithvi-chouhan)
