# SaaS customer churn and revenue analytics
**Khushi Khandekar · Power BI adaptation and SQL case study · Synthetic data through December 2024**

Which plan deserves the first retention experiment? Starter lost 368 of its 1,306 opening customers during 2024. Its churn rate of **28.18%** exceeded Growth (23.64%) and Enterprise (9.12%). Starter accounts for two thirds of the 552 opening customers lost. Compare tenure and acquisition channels within Starter before testing an onboarding change. The data show an association and cannot establish its cause.

## 2024 reconciliation

| Measure | Result | Basis |
|---|---:|---|
| Customer churn | 22.87% | 552 losses among 2,414 opening accounts |
| Customer retention | 77.13% | 1,862 opening customers remained |
| Net additions | 960 | 1,734 starts less 774 exits |
| Closing active subscriptions | 3,374 | 2,414 opening plus 960 net additions |
| Closing MRR | ₹13.56 Cr | Monthly charges on active subscriptions |
| Annualized run rate | ₹162.76 Cr | Unrounded closing MRR × 12 |
| Marketing spend | ₹10.16 Cr | 2024 channel spend |
| Blended acquisition cost | ₹58,587 | Spend per new subscription |

The 774 exits include 222 customers who joined and left in 2024. Including those 222 in opening-cohort churn would mix populations. The overview and subscription KPI cards use opening-cohort churn. The plan and country charts still reference the earlier Customer Churn % measure. Customer Analytics also retains the original Active Customers field. See [metric checks and DAX](docs/checks.md) before comparing those visuals.

## Explore the project

1. Open [the report](report/SaaS-INR.pbix) in Power BI Desktop. The five tabs cover the executive overview, revenue, customers, subscriptions and marketing. For refresh, edit the Source step of each Power Query query to point to its matching CSV in Dataset. Keep the existing currency transformations. The CSV amounts are in USD and the report uses a fixed illustrative ₹92.39 per USD. One crore equals ten million rupees.
2. Open [analysis.sql](sql/analysis.sql) in MySQL Workbench with a default schema selected and temporary table privileges. Run the whole file in one session. It embeds the required columns from two CSVs, produces six result sets and drops its temporary tables. Reconnect before retrying an interrupted run. [Read the queries](sql/queries.sql) or [inspect the results](docs/results.md). SQL runs independently of the report.
3. Use [the saved field inventory](docs/visuals.md) to trace visuals. Snapshot values use the closing subscription status. Avoid interpreting a snapshot as a historical trend.

## Credits and scope

Adapted from [RevenuePulse by Md Yusuf](https://github.com/mdyusufanalytics/RevenuePulse-SaaS-Revenue-Intelligence), distributed under the [MIT license](LICENSE). The source supplies the synthetic CSVs, report design and base measures. This adaptation reconnects local sources, converts currency in Power Query, adds INR card measures and replaces the filled map with a country comparison. The separate SQL reconciliation and documentation were prepared with AI assistance. The uploaded PBIX is preserved as supplied.
