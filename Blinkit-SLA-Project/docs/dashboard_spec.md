# Blinkit Delivery SLA — Dashboard Specification

## 1. Dashboard Overview

**Dashboard Name:** Blinkit SLA Performance Dashboard

**Purpose:** Monitor delivery SLA compliance and identify poorly performing clusters, hour bands and product categories.

**Target Audience:** Regional Operations Director, Store Managers and Operations Team.

**Reporting Period:** October 5 – November 1, 2026.

**Reporting Frequency:** Weekly.

**KPI Target:** At least 80% of delivered orders completed within 10 minutes.

## 2. Key Performance Indicators

| KPI | Definition | Target |
|---|---|---|
| Overall SLA Compliance | Percentage of delivered orders completed within 10 minutes | >=80% |
| First 7 Days Compliance | SLA compliance during the first seven days | >=80% |
| Last 7 Days Compliance | SLA compliance during the last seven days | >=80% |

## 3. Dashboard Components

### A. KPI Cards

Three KPI cards display:
- Overall SLA: 79.01%.
- First 7 Days: 80.97%.
- Last 7 Days: 76.14%.

These cards provide a quick overview of delivery performance.

### B. Daily SLA Trend

**Chart Type:** Line Chart.

**Data Source:** daily_compliance.csv.

**Purpose:** Display daily SLA compliance over the 28-day reporting period.

**Key Observation:** The lowest daily compliance was 72.86% on October 31, 2026.

An 80% reference line represents the SLA target.

### C. Cluster vs Hour Band Heatmap

**Chart Type:** Heatmap.

**Data Source:** cluster_band_cells.csv.

**Dimensions:** Six clusters and four hour bands.

**Measure:** SLA compliance percentage.

**Colour Interpretation:**
- Red: Poor performance.
- Yellow: Moderate performance.
- Green: Better performance.

**Key Observation:** Whitefield – Lunch recorded the lowest compliance at 42.63%.

### D. Category SLA Compliance

**Chart Type:** Bar Chart.

**Data Source:** category_compliance.csv.

**Purpose:** Compare SLA compliance across five product categories.

**Key Observation:** Fruits & Vegetables recorded the lowest category compliance at 62.40%.

### E. Cluster Filter

The cluster filter allows users to select a particular cluster and examine its performance in the heatmap.

## 4. Data Sources

| File | Purpose |
|---|---|
| cluster_band_cells.csv | Cluster and hour-band performance |
| daily_compliance.csv | Daily SLA trend |
| category_compliance.csv | Category performance |
| kpi_summary.csv | KPI cards |
| focus_delivery_minutes.csv | Detailed delivery-time analysis |

## 5. KPI Calculation

SLA compliance is calculated as:

SLA Compliance (%) = (Orders delivered within 10 minutes / Total delivered orders) × 100

An order delivered in exactly 10 minutes is considered within SLA.

Cancelled orders are excluded from the compliance denominator.

## 6. Dashboard Usage

1. Review the KPI cards to understand overall performance.
2. Examine the daily trend to identify changes over time.
3. Use the heatmap to identify poorly performing cluster-hour combinations.
4. Examine the category chart to identify categories requiring investigation.
5. Use the cluster filter to focus on a particular cluster.

## 7. Limitations

- The dataset is simulated for academic purposes.
- The dashboard is based on historical data, not real-time operations.
- The dashboard identifies performance patterns but does not establish their causes.
- Recommendations require further operational investigation.

## 8. Expected Business Value

The dashboard helps management identify delivery performance gaps, compare operational areas and prioritise investigations to improve SLA compliance.