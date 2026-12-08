# Superstore Sales Dashboard (Power BI)

Interactive Power BI dashboard analysing sales, profit, discounts and customers for a retail "Superstore" business.

![Dashboard](docs/dashboard_screenshot.png)

## Dataset
`data/superstore_sales.csv` — 9,994 rows, 20 columns, Jan 2022 – Dec 2025, in the classic Superstore schema
(Order, Ship, Customer, Geography, Product, Sales, Quantity, Discount, Profit).

> **Note:** this is a synthetically generated sample that follows the Superstore schema. Swap in the original Tableau/Kaggle Superstore file if you prefer; the measures work unchanged (adjust the Date table range).

## Dashboard contents
- **KPI cards:** Sales, Profit, Margin %, Orders, Customers, Avg Discount
- **Visuals:** monthly trend, sales by category, segment donut, profit by sub-category, top states, margin by region
- **Interactivity:** slicers (Year, Region, Segment, Category), cross-filtering, drill-down (Category > Sub-Category), tooltips

## Rebuild steps
1. Open Power BI Desktop > Get Data > Text/CSV > `data/superstore_sales.csv` (or use `powerbi/power_query.m`).
2. Create the Date table and measures from `powerbi/measures.dax`; relate `Date[Date]` to `Superstore[Order Date]`.
3. Build the visuals listed above and add the slicers.
4. Save as `powerbi/Superstore_Sales_Dashboard.pbix`.

## Key insights (from this dataset)
- Technology drives most sales and profit; Furniture is loss-making overall.
- Tables, Chairs and Bookcases lose money, largely due to heavy discounting.
- Sales peak in Sep, Nov and Dec.

## Structure
```
data/      superstore_sales.csv
docs/      dashboard_screenshot.png
powerbi/   measures.dax, power_query.m  (+ your .pbix)
```
