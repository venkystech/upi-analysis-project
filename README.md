# UPI Transactions Analysis — End to End Data Analytics Project

## Project Overview
An end-to-end data analytics project analyzing 2000 UPI transactions across India using MySQL for data modeling and querying, and Power BI for interactive dashboard visualization. The project covers the complete data analytics workflow — from schema design to business insights.

## Tools & Technologies
- **MySQL** — Database design, schema creation, data analysis
- **Excel** — Data storage and Power BI data source
- **Power Query (M Language)** — Data transformation and custom column creation
- **DAX** — Calculated measures for KPIs
- **Power BI Desktop** — Interactive dashboard and data modeling

## Dataset
2000 UPI transactions across 4 relational tables:

| Table | Description | Rows |
|---|---|---|
| `transactions` | Core fact table — transaction details, amount, app, status | 2000 |
| `users` | User demographics — age group, gender, state, bank | 200 |
| `platform_stats` | Monthly UPI app performance metrics | Aggregated |
| `state_adoption` | State-wise UPI adoption statistics | Aggregated |

## Data Model
- **Relationship**: `transactions[user_id]` → `users[user_id]` (Many to One)
- **Fact table**: `transactions`
- **Dimension table**: `users`
- `platform_stats` and `state_adoption` used as independent aggregate tables

## SQL Analysis (queries.sql)
8 analytical queries covering:
- Total transaction amount by UPI app (GROUP BY + ORDER BY)
- Top spending categories (AVG + GROUP BY)
- Success vs Failed transaction rates (Subquery + percentage calculation)
- Top 10 states by transaction volume (LIMIT)
- Most preferred app by age group (INNER JOIN + GROUP BY)
- Monthly transaction trend (GROUP BY year, month)
- High value transactions by app (HAVING clause)
- Android vs iOS spending behavior (GROUP BY device_type)
- App ranking by total amount (RANK() window function)

## Power Query Transformations
Two custom columns created in Power Query:
- **Amount Category** — Classifies transactions as Low (≤500), Medium (≤5000), High (>5000)
- **Day of Week** — Extracts day name from transaction date using `Date.DayOfWeekName()`

## DAX Measures
```
Total Transactions = COUNT(transactions[transaction_id])
Total Amount = SUM(transactions[amount])
Success Rate = DIVIDE(COUNTROWS(FILTER(transactions, transactions[status] = "Success")), COUNT(transactions[transaction_id])) * 100
Avg Transaction Value = AVERAGE(transactions[amount])
```

## Power BI Dashboard
5 pages covering different analytical perspectives:

**Page 1 — Overview**
- 4 KPI cards (Total Transactions, Total Amount, Success Rate, Avg Value)
- App-wise transaction amount bar chart
- Transaction status donut chart
- Year slicer

**Page 2 — Transaction Analysis**
- Monthly trend line chart (year-over-year comparison)
- Category-wise spend bar chart
- Device type bar chart

**Page 3 — User Behavior**
- Transactions by age group
- Gender distribution donut
- Preferred app by age group stacked bar

**Page 4 — Regional Analysis**
- State-wise transaction volume
- UPI adoption % by state

**Page 5 — Main Dashboard (Single Canvas 1920x1080)**
- All key insights on one professional canvas
- 12 visuals including KPIs, trends, regional and behavioral analysis
- Year and app slicers for dynamic filtering

## Key Insights
- GPay leads in total transaction value across all years
- Android users account for majority of UPI transactions
- Transaction success rate is consistently above 91%
- Investment and Education are top spending categories
- Tamil Nadu and Gujarat lead in transaction volume
- Medium value transactions (₹500-₹5000) dominate UPI usage
- HDFC and ICICI are most active sender banks

## Project Structure
```
UPI-Analysis-Project/
│
├── schema.sql              — Table creation scripts
├── queries.sql             — 8 analytical SQL queries
├── UPI_Analysis.xlsx       — Data source (4 sheets)
├── UPI_Dashboard.pbix      — Power BI dashboard file
├── UPI_Professional_Theme.json — Custom Power BI theme
└── README.md               — Project documentation
```

## How to Use
1. Run `schema.sql` in MySQL to create the database and tables
2. Import data into MySQL tables
3. Run `queries.sql` to execute all analytical queries
4. Open `UPI_Dashboard.pbix` in Power BI Desktop
5. Refresh data connection pointing to `UPI_Analysis.xlsx`
