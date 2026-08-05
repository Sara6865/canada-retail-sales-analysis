# Canada Retail Sales Analysis — Where Should We Expand Next?

A data analysis project built around a simple business scenario: imagine you're the analyst for a Canadian retail chain trying to decide where to open the next store. This project walks through the full process — from raw government data to a final dashboard — using Python, SQL, and Power BI.

## The data

The source is Statistics Canada's **Monthly Retail Trade Sales by Province and Territory** (Table 20-10-0056-01), covering January 2017 to May 2026. It includes monthly sales broken down by province, city, industry category, and sales channel (in-store vs. e-commerce), both raw and seasonally adjusted.

## How it was built

1. **Cleaning (Python / pandas)** — The raw file had 17 columns and ~78,700 rows. I kept the 6 that mattered, converted the date column, scaled the sales values (the raw numbers are in thousands), and dropped rows with no reported value. Ended up with 68,463 clean rows.
2. **Analysis (SQL / MySQL)** — Loaded the clean data into MySQL and wrote four queries, each built to answer one specific business question.
3. **Dashboard (Power BI)** — Took the query results and built a single-page dashboard with KPI cards and four charts.

## The questions I was trying to answer

**Which provinces grew the fastest?**
Comparing 2018 to 2025, Quebec stood out — 39% growth on a market that's already worth $187 billion. Some smaller provinces (Nunavut, PEI) grew faster in percentage terms, but off a much smaller base, so the risk/reward is different. Ontario remains the biggest market by far ($320B) with solid, if less dramatic, growth (32%).

**Is there a seasonal pattern?**
Yes, and it's pretty consistent — sales dip in February and climb steadily to a peak in May, then ease off before picking up again toward the holidays. Useful for planning inventory and staffing rather than getting caught off guard every spring.

**How are individual cities doing?**
Only Montréal, Toronto, and Vancouver have seasonally adjusted data at the city level (a real limitation of the dataset, not something I could work around). Montréal led with 42% growth, ahead of Toronto (39%) and Vancouver (35%) — which lines up nicely with Quebec's strong provincial numbers.

**What's happening with online sales?**
E-commerce's share of total retail sales nearly tripled, from 2.6% in 2017 to 7% in 2025. There's a clear jump in 2020 (COVID), and the share never dropped back down afterward — it's a permanent shift, not a blip.

## Bottom line

If I were actually advising this retail chain, I'd point them toward Quebec — specifically the Montréal area — as the strongest combination of growth and market size. Ontario is the safer bet if the priority is sheer sales volume. And regardless of where they expand physically, the e-commerce trend suggests they shouldn't be ignoring their online channel.

## A limitation worth mentioning

This analysis is based purely on total sales volume and growth. It doesn't account for competition, population growth, real estate costs, or local purchasing power — all things a real expansion decision would need. Consider this a first pass, not the final word.

## Tools

Python (pandas) · MySQL · Power BI · Statistics Canada open data

---

*Data source: Statistics Canada, Table 20-10-0056-01*
