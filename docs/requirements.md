# Blinkit Delivery SLA Diagnostic

## 1. Stakeholder Analysis

Stakeholder analysis helps identify the people involved in the project, their interests, their influence and how we should communicate with them.

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional Operations Director | High | High | Manage Closely | Discuss requirements and share weekly results |
| Dark Store Managers | High | Low | Keep Informed | Share cluster-level delivery performance |
| Rider Fleet Lead | High | High | Manage Closely | Coordinate rider allocation decisions |
| Finance Team | Low | High | Keep Satisfied | Share important cost and resource findings |
| Data Team | High | High | Manage Closely | Verify delivery records and calculations |
| Category Team | Low | Low | Monitor | Share relevant category-level findings when needed |
| Customers | High | Low | Keep Informed | Consider their delivery experience and complaints |

**Official number ownership:**

- The Regional Operations Director owns the Sub-10-Minute Compliance KPI.
- The `orders` table in `blinkit_sla.db` is the official data source for delivery times and compliance calculations.
- The Data Team is responsible for checking the accuracy of the data used in the analysis.
### Questions and Playback

**Rewritten Questions**

1. How would you like to compare delivery performance across different clusters?
   - The original question was poor because it asked the client to choose a chart instead of understanding their needs.

2. How frequently do you need delivery performance information to make decisions?
   - The original question was poor because it assumed real-time updates were necessary without understanding the decision-making frequency.

3. What information would help you identify which clusters require operational improvements?
   - The original question was poor because listing every late order may not help identify the main problem areas.

**Playback**

The regional operations director wants to improve Blinkit's delivery performance in Mumbai and Bengaluru. Currently, she receives only a weekly city-wide average, which does not identify the problematic clusters or hours. She needs a weekly dashboard that shows delivery compliance by cluster, hour band and product category. We will analyse four weeks of order data, identify the three worst-performing segments and recommend where operational resources should be focused.
### Ask → Need → Build

| Ask | Actual Need | What We Will Build |
|---|---|---|
| Real-time dashboard of every late order | Identify poorly performing clusters | Weekly cluster performance dashboard |
| Add more riders everywhere | Identify where additional riders are needed | Analysis of delivery performance by cluster and hour |
| See all late orders | Understand which product categories experience delays | Category-wise delivery analysis |

**Need Statement**

The Regional Operations Director needs to identify poorly performing delivery clusters every week so that she can allocate riders and operational resources effectively and achieve at least 80% delivery compliance in every cluster and hour band.

## 2. KPI Definition

| Field | Description |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders completed within 10 minutes |
| Question Answered | Are orders being delivered within the promised 10-minute time? |
| Formula | (Number of delivered orders with delivery_minutes <= 10 / Total delivered orders) × 100 |
| Counted On | Delivered orders only. Cancelled orders are excluded. |
| Date Used | order_date |
| Cut By | City, cluster, hour band and product category |
| Target | At least 80% |
| Deadline | End of the next quarter |
| Starting Point | 79.01% (calculated in Part B) |
| Owner | Regional Operations Director |
| Source | orders table in blinkit_sla.db |

### Boundary Note

The project uses delivery_minutes <= 10, meaning an order delivered in exactly 10 minutes is considered on time.

If we use delivery_minutes < 10 instead, exactly 10-minute deliveries are considered late. This changes the overall compliance from 79.01% to 57.75%. Therefore, the boundary condition must be clearly defined to avoid incorrect calculations.

## 3. Decision Log

| Date | Decision | Roles Agreed | Why It Matters |
|---|---|---|---|
| 2026-11-29 | Use <= 10 minutes as the on-time rule | Data Analyst, Regional Operations Director | Ensures consistent KPI calculations |
| 2026-11-29 | Use weekly reporting instead of real-time reporting | Data Analyst, Regional Operations Director | Matches the actual decision-making frequency |

## 4. Project Scope

### Included
- Analysis of four weeks of simulated delivery data.
- Delivery compliance by city and cluster.
- Delivery compliance by hour band.
- Product category analysis.
- Identification of three worst-performing segments.
- Statistical analysis using Excel.
- Dashboard specification using Tableau Public.
- Final recommendations for improving delivery performance.

### Out of Scope
- Real-time delivery tracking because weekly reporting is sufficient.
- Building a mobile application because the project focuses on data analysis.
- Actual rider allocation because the simulated dataset does not provide live rider availability.
- Integration with real Blinkit systems because the project uses simulated data.
### Heatmap Analysis

The heatmap compares SLA compliance across six clusters and four hour bands. The target is 80% compliance.

The analysis identifies 3 cluster-hour cells below 60% compliance and 8 cells below the 80% target. Whitefield–Lunch (42.63%) and Andheri–Evening (48.49%) are among the weakest-performing cells.

These results help operations management identify specific areas and time periods that may require operational improvements.
# Part C — Excel Statistical Analysis

## 1. Statistical Measures

Excel was used to calculate the mean, median and sample standard deviation of delivery times for three selected cluster-hour combinations.

| Cluster | Hour Band | Mean | Median | Standard Deviation |
|---|---|---:|---:|---:|
| Andheri | Evening | 11.95 | 11 | 3.71 |
| Whitefield | Lunch | 11.07 | 11 | 1.82 |
| Thane | Morning | 8.17 | 8 | 1.78 |

## 2. SLA Percentage Analysis

Two measures were calculated:

- Within 10 minutes: delivery time less than or equal to 10 minutes.
- Strictly below 10 minutes: delivery time less than 10 minutes.

| Cluster | Hour Band | Within 10 | Below 10 |
|---|---|---:|---:|
| Andheri | Evening | 48.49% | 30.72% |
| Whitefield | Lunch | 42.63% | 17.13% |
| Thane | Morning | 93.40% | 77.66% |

## 3. Heatmap Analysis

A heatmap was created using conditional formatting to compare SLA compliance across six clusters and four hour bands.

- 3 cells have compliance below 60%.
- 8 cells have compliance below the 80% target.
- Whitefield–Lunch and Andheri–Evening are major areas of concern.

## 4. Conclusion

The statistical analysis shows considerable differences in delivery performance across cluster-hour combinations. Whitefield–Lunch has the lowest compliance among the selected cells, while Thane–Morning performs strongly.

The heatmap helps identify specific combinations that require operational attention. These findings can support decisions about investigating staffing, demand patterns and delivery operations.