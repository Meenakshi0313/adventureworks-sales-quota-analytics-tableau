# AdventureWorks Sales Quota Analytics (Tableau)

An interactive two-page executive and sales operations dashboard built in **Tableau Public** analyzing sales quota allocation, year-over-year pacing, territory performance, and rep-level concentration across AdventureWorks' quota-carrying sales team.

🔗 **[View Live Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/meenakshi.singh1303/viz/AdventureWorks_Sales_Quota_Analytics/SalesQuotaDistributionPacing)**

---

## Dashboard Previews

<details>
<summary><strong>Page 1: Executive Quota Overview (Click to expand)</strong></summary>

<br>

![Executive Quota Overview](images/01_executive_quota_overview.png)

</details>

<details>
<summary><strong>Page 2: Sales Quota Distribution &amp; Pacing (Click to expand)</strong></summary>

<br>

![Sales Quota Distribution & Pacing](images/02_sales_quota_distribution_and_pacing.png)

</details>

---

## Business Objectives & Key Questions Answered

* **Quota Scale & Growth:** How has total assigned sales quota evolved across fiscal quarters from 2010 to 2013, and what is the latest year-over-year growth trajectory?
* **Geographic Concentration:** Which territory groups and countries carry the largest share of quota responsibility?
* **Seasonality & Pacing:** How do quarterly quota targets distribute across regions (`Q1`–`Q4`), and when do peak quota periods occur?
* **Sales Team Concentration (Pareto Analysis):** How heavily does AdventureWorks rely on its top-performing quota reps versus the broader sales organization?

---

## Dashboard Architecture & Key Metrics

### Page 1: `Executive Quota Overview`

* **KPI Summary Cards:**
  * **Total Sales Quota:** `$95.71M` across all active quota periods
  * **Active Quota Reps:** `17` quota-carrying sales personnel
  * **Avg Quota per Rep:** `$5.63M` cumulative average per rep
  * **Avg Quota per Period:** `$7.98M` average quota per reporting period
  * **YoY Quota Growth %:** `-18.80%` year-over-year quota variance
* **Visuals:**
  * **Quota Trend Over Time:** Quarterly quota trajectory (`2011 Q1` – `2013 Q3`) highlighting the `2012 Q3` peak (`$13.73M`).
  * **Quota by Territory Group / Country:** Horizontal bar breakdown showing North America (`$61.82M` US, `$11.46M` Canada) and Europe (`$10.51M` UK, `$5.56M` France, `$2.29M` Germany) leadership.
  * **Employee Quota Comparison:** Multi-year stacked bar chart (`2010`–`2013`) comparing individual quota ramp and tenure across all 17 reps.
  * **Quota Summary Table:** Granular country-by-rep table displaying individual quota totals and `% of Total Quota` share.

### Page 2: `Sales Quota Distribution & Pacing`

* **KPI Summary Cards:**
  * **Top Rep Quota:** `$12.20M` (`Jillian Carson`)
  * **Median Rep Quota:** `$4.37M` (`Garrett R Vargas`)
  * **Top 3 Rep Share %:** `36.72%` of total company quota held by the top 3 reps
  * **Peak Quarter Quota:** `$13.73M` highest single-quarter quota allocation
  * **Top Territory Share %:** `20.47%` single territory-quarter peak share (`United States Q3/Q4`)
* **Visuals:**
  * **Territory × Quarter Pacing Heatmap:** Matrix comparing `Q1`–`Q4` quota intensity across all territories.
  * **Quota by Job Title / Role:** Role-level quota split contrasting `Sales Representative` (`$93.33M`) against regional `Sales Manager` roles (`$2.40M` combined).
  * **Cumulative Quota Concentration:** Full-width Pareto curve tracking cumulative quota share across all 17 reps ranked from highest to lowest.

---

## Data Hygiene & Technical Implementation

* **Pre-Build Table Audit & Gold Views:** Ran pre-build data quality checks on source tables first [`sql/audit_sales_quota.sql`](sql/audit_sales_quota.sql) to verify row counts, null/negative values, and foreign-key integrity before creating the standardized reporting views under `gold_quota` [`sql/views_sales_quota.sql`](sql/views_sales_quota.sql)
* **Star-Schema Modeling:** Built on `fact_sales_quota` joined to `dim_employees`, `dim_territories`, and `dim_date` (`data/` and `tableau/`).
* **Quota Scope Filtering:** Filtered `SUM(Sales Amount Quota)` to non-null records to isolate the **17 active quota-carrying sales reps** and exclude 273 non-quota company employees.
* **Context-Aware LOD Calculations:** Implemented `FIXED` Level-of-Detail expressions paired with **Context Filters** (`Year`, `Territory Group`, `Territory Country`) so dynamic KPIs recalculate accurately while preserving multi-year trends and benchmark cards.
* **UX & Navigation:** Standardized `1200 × 900` dual-page canvas featuring custom page-navigation buttons, a collapsible Show/Hide filter drawer (`≡`), and custom hover tooltips across every chart.

---

## Tools Used

* **SQL Server (`AdventureWorksDW2025`):** Data auditing and `gold_quota` views.
* **Tableau Public:** Context and LOD calculations, interactive dashboard design.
* **Star-Schema Extracts (`data/` & `tableau/`):** `fact_sales_quota`, `dim_employees`, `dim_territories`, `dim_date`.

---

## Repository Structure

```text
adventureworks-sales-quota-analytics-tableau/
├── README.md
├── data/
├── image/
│   ├── 01_executive_quota_overview.png
│   └── 02_sales_quota_distribution_and_pacing.png
├── sql/
│   ├── audit_sales_quota.sql
│   └── views_sales_quota.sql
└── tableau/
