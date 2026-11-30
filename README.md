# Blinkit Delivery SLA Diagnostic

## Project Overview

This project analyses simulated Blinkit delivery data to identify delivery performance gaps across cities, clusters, hour bands and product categories.

The objective is to evaluate delivery performance against a target of at least 80% of delivered orders completed within 10 minutes.

The analysis uses SQL, Excel and Tableau to convert raw order data into meaningful operational insights.

**Reporting Period:** October 5 – November 1, 2026

## 📊 Live Tableau Dashboard

Explore the interactive Blinkit Delivery SLA Performance Dashboard:

[**View Blinkit SLA Dashboard on Tableau Public**](https://public.tableau.com/views/Blinkit_SLA_DASHBOARD/BlinkitSLAPerformanceDashboard)

The dashboard includes:
- Overall SLA compliance: 79.01%
- First 7 days vs Last 7 days performance
- Daily SLA trend with an 80% target
- Cluster-wise and hour-band heatmap
- Category-wise SLA analysis

## Business Problem

The Regional Operations Director needs to identify areas where delivery performance is below the 80% SLA target.

The project investigates:
- Overall delivery SLA compliance.
- Performance across clusters and hour bands.
- Daily delivery performance trends.
- Product category performance.
- Differences in delivery times.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Generate simulated order data |
| SQLite | Store and query order information |
| SQL | Data analysis and aggregation |
| Excel | Statistical analysis and heatmap |
| Tableau Public Desktop | Interactive dashboard |
| GitHub | Project documentation and submission |

## Project Structure

```text
Blinkit-SLA-Project/
│
├── docs/
│   ├── requirements.md
│   ├── dashboard_spec.md
│   └── one_page_report.md
│
├── generate_data.py
├── blinkit_sla.db
├── verify.sql
├── 01_foundations.sql
├── 02_aggregation_joins.sql
├── 03_segments.sql
├── 04_trend.sql
│
├── cluster_band_cells.csv
├── daily_compliance.csv
├── category_compliance.csv
├── kpi_summary.csv
├── focus_delivery_minutes.csv
│
├── README.md
└── ai_log.md
```

Add the saved Tableau workbook to the repository if your assignment requires it.

## Dataset Information

- Total orders: 6,000
- Reporting period: 4 weeks
- Stores: 13
- Live stores: 12
- Delivered orders: 5,616
- Cancelled orders: 384
- Clusters: 6
- Hour bands: 4

The dataset is simulated for academic analysis and does not represent actual Blinkit operational records.

## KPI Definition

**SLA Compliance (%)**

(Number of delivered orders completed within 10 minutes / Total delivered orders) × 100

An order delivered in exactly 10 minutes is counted as within SLA.

Cancelled orders are excluded from the calculation.

**Target:** At least 80%.

## Key Results

| Metric | Result |
|---|---:|
| Overall SLA compliance | 79.01% |
| First 7 days | 80.97% |
| Last 7 days | 76.14% |
| Whitefield – Lunch | 42.63% |
| Andheri – Evening | 48.49% |
| Koramangala – Evening | 59.54% |
| Thane – Morning | 93.40% |
| Fruits & Vegetables | 62.40% |

## Analysis Performed

### SQL
- Filtering and sorting
- Aggregations and grouping
- Joins
- Subqueries and CTEs
- Window functions and ranking
- Daily trend analysis

### Excel
- Mean
- Median
- Standard deviation
- SLA percentage calculations
- Conditional formatting heatmap

### Tableau
- KPI cards
- Daily SLA trend line chart
- Cluster-hour heatmap
- Category compliance bar chart
- Cluster filter
- 80% SLA target reference line

## Key Recommendations

1. Investigate Whitefield during lunch hours.
2. Review evening delivery operations in Andheri and Koramangala.
3. Examine the Fruits & Vegetables category.
4. Monitor SLA compliance weekly.
5. Investigate staffing, demand and rider availability in poorly performing periods.

## How to Run

1. Install Python.
2. Run `python generate_data.py` to generate the SQLite database.
3. Open `blinkit_sla.db` using DB Browser for SQLite.
4. Execute the SQL scripts in order.
5. Use the exported CSV files in Excel and Tableau.

**Important:**Run the data generator only when you want to recreate the simulated dataset. Running it again may overwrite the existing database.
