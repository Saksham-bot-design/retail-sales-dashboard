# Retail Sales Performance Dashboard

SQL and Power BI analysis of 10,000 retail order lines (2022-2025) to find what drives sales growth and what is hurting profit.

## Business Problem
Sales have grown every year, but management wants to know which regions, categories and discount levels help or hurt profit, and where to act.

## Dataset
- Synthetic retail dataset (Superstore-style structure, Indian cities, values in INR)
- 10,000 order lines, 4,000 unique orders, 19 original columns, January 2022 - December 2025
- Key columns: order and ship dates, region, state, category, sub-category, sales, quantity, discount, profit
- **Note:** the data is synthetic, so the findings demonstrate the analysis method, not real business results.

## Tools
MySQL (Workbench), Excel, Power BI, GitHub

## Data Cleaning and Preparation
- Checked for duplicate rows, missing values, invalid dates (ship date before order date) and extra spaces in text. None found.
- Created new columns: `delivery_days`, `discount_band` (0%, 1-20%, 30%+), `order_year`, `order_month`, `order_quarter`

## Approach
1. Inspected the data in Excel (size, types, totals).
2. Loaded it into MySQL and cleaned it.
3. Wrote SQL queries for each business question (aggregations, GROUP BY, window functions such as LAG and NTILE).
4. Built a Power BI dashboard (date table, DAX measures, slicers) and validated its totals against the SQL results.

## Key Metrics
| Metric | Value |
|---|---|
| Total sales | 385,448,711.54 (about INR 38.5 crore) |
| Total profit | 62,786,637.26 |
| Profit margin | 16.29% |
| Total orders | 4,000 (10,000 order lines) |
| Average delivery time | 4.3 days |

## Key Findings

**1. Growth is healthy but slowing.** Sales rose from 75.8M (2022) to 117.4M (2025). Year-over-year growth slowed from 17.3% to 16.3% to 13.6%. Margin rose from 15.2% to 16.8% in 2024, then dipped to 16.4% in 2025.

**2. Sales are strongly seasonal.** October to December bring in 32% of annual sales. December peaks at 46.7M and February is lowest at 20.3M (a 2.3x gap). November sells 41.2M but earns a thin 13.1% margin, against 18.5% in December.

**3. Heavy discounts destroy profit.** Orders at 0% discount earn a 27.38% margin, 1-20% earn 11.29%, and 30%+ run at -9.39%. The 30%+ band is 2,286 order lines (22.9%) and loses 5.97M. Of the 10.8M lost on loss-making order lines, 73% (7.9M) came from this band.

**4. Three sub-categories lose money.** Tables lose 2.16M (margin -4.67%), Bookcases 1.14M (-3.24%) and Supplies 0.05M (-2.60%). Tables and Bookcases bring in 81.5M of sales (about 21% of the total) yet make a loss. The five worst products are all Table models.

**5. Profit is concentrated in Technology, mainly Copiers.** Copiers earned 44.37M (about 71% of total profit) at a 31.57% margin. Technology as a whole earned about 93% of profit. Machines have high sales (72.6M) but a thin 5.87% margin.

**6. States differ in margin.** Uttar Pradesh (6.97M), Karnataka (6.89M) and Madhya Pradesh (6.03M) lead profit and together bring in about 32% of it. Bihar has the lowest margin (9.5%) and Tamil Nadu is low too (14.3%, despite 34.7M in sales). West Bengal and Rajasthan run the highest at about 18.4%.

**7. Customers are spread widely.** The top 10% of customers bring in 22.4% of revenue, far from an 80/20 pattern. The top 10 customers are all profitable (228K to 585K each).

**8. Shipping.** Standard Class handles 61% of order lines and takes 5.5 days on average. "Same Day" averages 0.5 days, which in real data would be worth questioning.

## Recommendations
1. Cap discounts at about 20%, especially on low-margin products. Removing the 30%+ band losses would have raised total profit by about 9.5%.
2. Review pricing and supplier costs for Tables and Bookcases, and stop discounting them.
3. Prepare inventory and campaigns before Q4, and review November margins.
4. Reduce dependence on Copiers by growing Accessories and Phones (margins of 27.86% and 17.90%).
5. Investigate costs and discounting in low-margin states (Bihar, Tamil Nadu).
6. Find out what is driving the 2025 growth slowdown and margin dip.

## Dashboard
![Dashboard overview](images/dashboard_overview.png)
*Overview of sales, profit, margin and discount impact.*

![Dashboard filtered to 2025](images/dashboard_2025.png)
*Interactive filtering by year, region and category.*

The dashboard has five KPI cards, a monthly sales trend by year, profit by sub-category, profit by region, profit by discount band, and slicers for year, region and category.

## Limitations
- The dataset is synthetic, so findings demonstrate the method, not real business results.
- No cost, returns or overhead data, so the causes of low margins cannot be separated.
- The analysis is descriptive only (no forecasting or significance testing), and the discount effect is not proven to be the sole cause of losses.
- The dashboard uses a static CSV export, so it does not refresh automatically.

## Future Improvements
- Repeat the analysis on a real retail dataset.
- Add cost data and a sales forecast.
- Connect Power BI directly to MySQL.

## Repository Structure
```
retail-sales-dashboard/
├── data/         orders_final.csv, retail_sales_synthetic.csv
├── sql/          01_create_table.sql, load_orders.sql, 02_cleaning.sql, 03_analysis.sql
├── dashboard/    retail_dashboard.pbix
├── images/       dashboard screenshots
└── README.md
```

## How to Reproduce
1. Run `sql/01_create_table.sql`, then `sql/load_orders.sql` in MySQL.
2. Run `sql/02_cleaning.sql`, then `sql/03_analysis.sql`.
3. Open `dashboard/retail_dashboard.pbix` in Power BI Desktop (or load `data/orders_final.csv`).

## Contact
**Saksham Adish** | LinkedIn: [www.linkedin.com/in/saksham-adish-643269449](https://www.linkedin.com/in/saksham-adish-643269449) | Email: saksusepoy@gmail.com
