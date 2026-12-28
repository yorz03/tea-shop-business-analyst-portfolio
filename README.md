# Tea Shop Sales and Inventory Review

## Project brief

**Business question:** Where does the tea shop's recorded revenue come from, and which sample inventory items should be reviewed for reorder?

This beginner business analyst project explores a small tea shop sales file. It summarizes revenue by month, category, product, and region, then demonstrates how sales can connect to customer, employee, and inventory tables.

## Files

- `tea_shop_sales_analysis.xlsx` contains an overview, sales data, and customer, inventory, and employee tables.
- `dashboard_preview.html` is an interactive preview with region and category filters.
- `analysis_queries.sql` contains SQLite practice queries.

## Findings from the supplied sales rows

The file contains 20 sales records dated January and February 2026. Revenue is calculated as units multiplied by unit price. The source does not state a currency, so the workbook leaves the amount unit unspecified.

| Measure | Result |
| --- | ---: |
| Revenue | 1,633.25 |
| Units sold | 174 |
| Sales records | 20 |
| January revenue | 958.25 |
| February revenue | 675.00 |

Tea contributed 990.25 of recorded revenue, followed by accessories at 379.00 and gifts at 264.00. Green Tea was the top product by revenue at 365.50. South had the highest recorded regional revenue at 446.00, followed by North at 432.50.

February revenue was lower than January in this sample. The file has only 20 rows across two months, so this is a prompt to investigate data coverage and business context, not evidence of a sustained decline.

## Suggested next steps

1. Confirm that the sales extract covers all transactions for both months.
2. Add a full year of sales and compare the same number of days or complete months.
3. Add cost, discounts, and returns before assessing profit or product performance.
4. Review reorder thresholds against actual stock, supplier lead times, and expected demand.

## Data notes

The sales rows come from the supplied `tea_shop_sales.csv`. Customer IDs, employee IDs, customer records, employee records, and inventory details were added as synthetic practice data. They support table joins and inventory exercises but do not describe real customers, staff, or stock. Product IDs map to the product names in the sales rows.

## Data fields

| Sheet | Main fields |
| --- | --- |
| Sales Data | Date, Product, Category, Region, Units, Unit Price, Revenue, Month, Order ID, Product ID, Customer ID, Employee ID |
| Customers | Customer ID, Customer Name, Segment, Region, Signup Date, Channel |
| Inventory | Product ID, Product, Category, Supplier, On Hand, Reorder Level, Unit Cost, Unit Price, Stock Status |
| Employees | Employee ID, Employee Name, Role, Region, Hire Date |

## How to present this project

Explain the business question, show how revenue was calculated, walk through the monthly and category summaries, and describe the data limitations before making recommendations. Be clear that the extra customer, employee, and inventory records are synthetic.
