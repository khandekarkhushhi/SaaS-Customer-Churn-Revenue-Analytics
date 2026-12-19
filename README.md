# SaaS Customer Churn & Revenue Analytics

**Khushi Khandekar** · 5,000 synthetic customer accounts · 2024 analysis

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=flat-square&logoColor=black) ![SQL](https://img.shields.io/badge/SQL-155E75?style=flat-square) ![DAX](https://img.shields.io/badge/DAX-243B65?style=flat-square) ![Power Query](https://img.shields.io/badge/Power_Query-167353?style=flat-square)

[Power BI report](report/SaaS-INR.pbix) · [SQL queries](sql/queries.sql) · [Results](docs/results.md) · [DAX and validation](docs/checks.md)

**The customer base grew by 960 accounts in 2024, yet nearly one in four customers active at the start of the year left.** The Starter plan accounted for two thirds of those losses. This case study examines where to focus a retention experiment and how to measure its impact.

![Executive overview with 3,374 active subscriptions and 22.87% customer churn](previews/overview.png)

## Which plan should we investigate first?

| Plan | Active at start | Lost during 2024 | Churn |
|---|---:|---:|---:|
| Starter | 1,306 | 368 | **28.18%** |
| Growth | 571 | 135 | 23.64% |
| Enterprise | 537 | 49 | 9.12% |
| **Overall** | **2,414** | **552** | **22.87%** |

Starter churn was 19.06 percentage points higher than Enterprise churn. Compare tenure and acquisition channels within Starter, then test guided onboarding against the existing experience. Track 90-day retention for both groups over equal observation periods. These data alone cannot explain why customers left.

## How growth and churn fit together

- **Customer movement** — 2,414 opening accounts + 1,734 starts − 774 exits = 3,374 closing accounts.
- **Retention** — 1,862 of the 2,414 opening accounts stayed, giving 77.13% retention. The 222 customers who joined and left during 2024 count toward exits but were outside the opening cohort.
- **Revenue** — Closing monthly recurring revenue was ₹13.56 Cr. Annualizing the unrounded monthly amount gives ₹162.76 Cr in run rate.
- **Acquisition** — ₹10.16 Cr in marketing spend across 1,734 new subscriptions gives a blended cost of ₹58,587 per signup using unrounded spend.

## Explore the five report pages

The executive overview appears above. Select a page below to expand its preview. Each image links to the full-resolution export.

**Reading the report.** The 2024 cohort results above are the reference for churn by plan. The plan and country charts use the earlier churn measure. The Customer Analytics card counts all 5,000 accounts, including closed subscriptions. The Revenue Analytics growth card displays a currency symbol in this export, so its value should not be read as revenue or quoted as a verified growth rate.

<details>
<summary>Revenue Analytics</summary>

[![Revenue Analytics](previews/revenue.png)](previews/revenue.png)

</details>

<details>
<summary>Customer Analytics</summary>

[![Customer Analytics](previews/customers.png)](previews/customers.png)

</details>

<details>
<summary>Subscription Health</summary>

[![Subscription Health](previews/subscriptions.png)](previews/subscriptions.png)

</details>

<details>
<summary>Marketing Analytics</summary>

[![Marketing Analytics](previews/marketing.png)](previews/marketing.png)

</details>

[View the field assignments](docs/visuals.md)

## My contribution

I adapted the report for INR reporting, reconnected five CSV sources in Power Query, added crore displays and opening-cohort measures in DAX, and replaced the map with a country chart comparing active subscriptions and MRR. The SQL analysis independently checks the customer counts, plan breakdown and financial totals.

## Reproduce the results

1. Download the repository and open [SaaS-INR.pbix](report/SaaS-INR.pbix) in Power BI Desktop. To refresh, point each Power Query Source step to the matching CSV in [Dataset](Dataset/). Keep the existing conversion once. The report assumes a fixed ₹92.39 per USD for illustration.
2. Select a default schema in MySQL Workbench and run [analysis.sql](sql/analysis.sql) in one session with temporary table privileges. The script embeds the required fields from two CSVs and returns six result sets. The [short version](sql/queries.sql) shows the queries alone.
3. Compare with [the reference results](docs/results.md). The queries were checked in SQLite. Native MySQL execution and Power BI refresh remain unverified.

## Credits

Adapted from [RevenuePulse by Md Yusuf](https://github.com/mdyusufanalytics/RevenuePulse-SaaS-Revenue-Intelligence) under the [MIT license](LICENSE). The original project supplied the synthetic data, dashboard design and base measures. SQL reconciliation and documentation were prepared with AI assistance.
