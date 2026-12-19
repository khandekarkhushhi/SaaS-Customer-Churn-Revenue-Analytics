-- Snapshot and annualized run rate, fixed INR per USD
SELECT COUNT(*) AS all_customers, SUM(1-churned) AS active_customers,
ROUND(SUM(mrr*(1-churned))*92.39/10000000,2) AS mrr_cr,
ROUND(SUM(mrr*(1-churned))*92.39*12/10000000,2) AS arr_cr FROM rp_subscriptions;
-- Only accounts open immediately before 2024
SELECT COUNT(*) AS opening, COUNT(CASE WHEN end_date<'2025-01-01' THEN 1 END) AS lost,
ROUND(100.0*COUNT(CASE WHEN end_date<'2025-01-01' THEN 1 END)/COUNT(*),2) AS churn_pct
FROM rp_subscriptions WHERE start_date<'2024-01-01' AND (end_date IS NULL OR end_date>='2024-01-01');
-- Opening cohort by plan
SELECT plan_type, COUNT(*) AS opening, COUNT(CASE WHEN end_date<'2025-01-01' THEN 1 END) AS lost,
ROUND(100.0*COUNT(CASE WHEN end_date<'2025-01-01' THEN 1 END)/COUNT(*),2) AS churn_pct
FROM rp_subscriptions WHERE start_date<'2024-01-01' AND (end_date IS NULL OR end_date>='2024-01-01')
GROUP BY plan_type ORDER BY churn_pct DESC;
-- All subscription movements during 2024
SELECT SUM(CASE WHEN start_date>='2024-01-01' AND start_date<'2025-01-01' THEN 1 ELSE 0 END) AS additions,
SUM(CASE WHEN end_date>='2024-01-01' AND end_date<'2025-01-01' THEN 1 ELSE 0 END) AS exits FROM rp_subscriptions;
-- Spend and blended cost per signup
SELECT ROUND(SUM(spend)*92.39/10000000,2) AS spend_cr,
ROUND(SUM(spend)*92.39/(SELECT COUNT(*) FROM rp_subscriptions WHERE start_date>='2024-01-01' AND start_date<'2025-01-01'),0) AS cac_inr
FROM rp_marketing_spend WHERE period_key LIKE '2024-%';
-- Country chart cross-check
SELECT country, COUNT(*) AS active_customers, ROUND(SUM(mrr)*92.39/10000000,3) AS mrr_cr
FROM rp_subscriptions WHERE churned=0 GROUP BY country ORDER BY mrr_cr DESC;