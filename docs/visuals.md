# Power BI field inventory

Saved fields by page and visual. Each row lists the field roles used in the report.

## 🏠  Executive Overview 

- **clusteredBarChart** Category — subscriptions.plan_type · Y — Customer Churn %
- **lineStackedColumnComboChart** Category — Dim_Date.Month Name · Y — New MRR, Expansion MRR, Contraction MRR, Churned MRR · Y2 — Net MRR
- **donutChart** Category — customers.industry · Y — Total MRR
- **cardVisual** Data — Opening Cohort Churn
- **cardVisual** Data — CAC
- **slicer** Values — customers.industry
- **cardVisual** Data — Total MRR Cr
- **cardVisual** Data — Active Subscriptions
- **slicer** Values — subscriptions.plan_type
- **funnel** Category — subscription_events.event_type · Y — Sum(subscription_events.event_id)
- **slicer** Values — customers.country
- **treemap** Group — customers.acquisition_channel · Values — Total MRR
- **slicer** Values — Dim_Date.Year
- **cardVisual** Data — Average Customer LTV inr

## 💰 Revenue Analytics 

- **slicer** Values — subscriptions.plan_type
- **stackedAreaChart** Category — Dim_Date.Date · Series — subscriptions.plan_type · Y — Historical MRR
- **donutChart** Category — subscriptions.plan_type · Y — Total MRR
- **clusteredBarChart** Category — customers.industry · Y — Total MRR
- **cardVisual** Data — Historical MRR YoY %
- **slicer** Values — Dim_Date.Year
- **cardVisual** Data — ARR Cr
- **cardVisual** Data — Churned MRR Cr
- **slicer** Values — customers.industry
- **clusteredColumnChart** Category — Dim_Date.Month Name · Y — Contraction MRR, Churned MRR, Expansion MRR
- **lineChart** Category — Dim_Date.Month Name · Y — Historical ARR · Y2 — Historical MRR
- **slicer** Values — customers.country
- **cardVisual** Data — Expansion MRR Cr

## 👥 Customer Analytics 

- **clusteredBarChart** Category — customers.company_name · Y — Total MRR
- **slicer** Values — Dim_Date.Year
- **cardVisual** Data — Active Customers
- **cardVisual** Data — ARPC INR
- **clusteredBarChart** Category — customers.industry · Y — Average Customer LTV
- **slicer** Values — customers.country
- **cardVisual** Data — Active Customers
- **donutChart** Category — customers.employee_size · Y — Active Customers
- **cardVisual** Data — Average Customer LTV inr
- **lineStackedColumnComboChart** Category — Dim_Date.Month Name · Y — Churned Customers, New Customers · Y2 — Customer Growth
- **cardVisual** Data — New Customers
- **columnChart** Category — Dim_Date.Month Name · Series — subscriptions.acquisition_channel · Y — New Customers
- **cardVisual** Data — Average Customer Tenure Display
- **slicer** Values — subscriptions.plan_type
- **slicer** Values — customers.industry

## 🔄 Subscription Health 

- **clusteredBarChart** Category — customers.country · Y — Customer Churn %
- **lineChart** Category — Dim_Date.Month Year · Y — Active Subscriptions · Y2 — New Subscriptions
- **cardVisual** Data — Active Subscriptions
- **slicer** Values — customers.country
- **cardVisual** Data — Active Subscriptions
- **cardVisual** Data — Opening Cohort Churn
- **areaChart** Category — Dim_Date.Month Name · Y — Net Subscription Growth
- **slicer** Values — subscriptions.plan_type
- **slicer** Values — customers.industry
- **cardVisual** Data — Net Subscription Growth (Display)
- **cardVisual** Data — Opening Cohort Retention
- **slicer** Values — Dim_Date.Year
- **columnChart** Category — Dim_Date.Month Year · Y — Churned Subscriptions, New Subscriptions
- **cardVisual** Data — New Subscriptions
- **donutChart** Category — subscriptions.plan_type · Y — Active Subscriptions

## 📣 Marketing Analytics 

- **lineClusteredColumnComboChart** Category — Dim_Date.Month Year · Y — Marketing Spend op · Y2 — New Customers
- **cardVisual** Data — LTV:CAC Ratio Display
- **cardVisual** Data — CAC Payback Period Display
- **clusteredBarChart** Category — customers.acquisition_channel · Y — CAC
- **cardVisual** Data — CAC
- **slicer** Values — customers.country
- **donutChart** Category — marketing_spend.channel · Y — Marketing Spend op
- **clusteredBarChart** Category — customers.acquisition_channel · Y — LTV:CAC
- **lineClusteredColumnComboChart** Category — subscriptions.country · Tooltips — Active Subscriptions · Y — Active Subscriptions · Y2 — Total MRR
- **slicer** Values — Dim_Date.Year
- **cardVisual** Data — Net Revenue Retention
- **slicer** Values — subscriptions.plan_type
- **slicer** Values — customers.industry
- **cardVisual** Data — Marketing Spend
