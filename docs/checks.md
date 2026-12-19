# Metric definitions and Power BI checks

## Verified in the saved report layout

The overview uses Active Subscriptions and Opening Cohort Churn. Subscription Health uses both opening-cohort measures. The country comparison on Marketing Analytics uses Active Subscriptions for columns and numeric Total MRR for the line. India should show 705 active accounts and ₹2.92 Cr at 2024 year-end.

## Align the remaining visuals

Select 2024 and clear the country, industry and plan filters.

1. Executive Overview → Churn Rate by Plans. Replace Customer Churn % on the value axis with Opening Cohort Churn. Expect Starter 28.18%, Growth 23.64% and Enterprise 9.12%.
2. Subscription Health → Churn Rate by Country. Use Opening Cohort Churn on the value axis for the same definition. The overall rate is weighted by opening customers.
3. Customer Analytics → top Active Customers card. It still uses the original Active Customers field. If it returns 5,000, rename the card Total Customers or switch it to Active Subscriptions for 3,374. The company-size donut can retain the entire population if labelled accordingly.

## DAX reference

These are the formulas used as the analysis specification. The measure names were checked in the visual definitions. The binary model expressions were not independently extracted. Reuse the existing measures. Both should be formatted as percentages.

```dax
Opening Cohort Churn =
VAR FirstDay = MIN(Dim_Date[Date])
VAR LastDay = MAX(Dim_Date[Date])
VAR Opening =
    FILTER(
        CALCULATETABLE(subscriptions, REMOVEFILTERS(Dim_Date)),
        subscriptions[start_date] < FirstDay &&
        (ISBLANK(subscriptions[end_date]) || subscriptions[end_date] >= FirstDay)
    )
VAR Lost =
    FILTER(Opening, NOT ISBLANK(subscriptions[end_date]) &&
                    subscriptions[end_date] <= LastDay)
RETURN DIVIDE(COALESCE(COUNTROWS(Lost), 0), COUNTROWS(Opening))
```

```dax
Opening Cohort Retention =
VAR Rate = [Opening Cohort Churn]
RETURN IF(NOT ISBLANK(Rate), 1 - Rate)
```

Use date-typed start and end columns, a contiguous calendar selection and a single year for the check. Compare the unfiltered 2024 result with 22.87%, then select Starter and check 28.18%. Clear filters after testing. If a slicer has no effect, inspect model relationships and visual interactions. Verify that the displayed refresh time corresponds to an actual refresh. Review local source paths for personal details before public sharing.

## Revenue and currency

The underlying USD amounts are converted once in Power Query at a fixed ₹92.39 per dollar. One crore is 10,000,000 rupees. Keep the original numeric Total MRR for charts. A card can use this display expression.

```dax
Total MRR Cr =
"₹" & FORMAT(DIVIDE([Total MRR], 10000000), "0.00") & " Cr"
```

## Verification scope

The PBIX archive passed integrity checks. Report layout inspection confirms field assignments. Six SQL analyses ran in SQLite using the supplied CSV extracts. Power BI rendering, refresh, filter interactions and native MySQL execution remain untested. Review local source paths before sharing publicly.
