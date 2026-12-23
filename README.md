# Can Instamart break even?

**Swiggy's break-even plan for Instamart works only if overheads almost stop growing.** At the company's target scale, INR 30 of contribution per order can cover about INR 889 crore of quarterly overheads. Instamart already carries about INR 803 crore.

*Independent student analysis by Prince Bhatia, using public filings. Not affiliated with Swiggy or Eternal.*

![Dashboard: how far behind is Instamart](page_1_gap.png)

## Key findings (Q2 FY27, July to September 2026)

| | Instamart | Blinkit |
|---|---|---|
| Net order value (INR crore) | 6,594 | 20,940 |
| Adjusted EBITDA (INR crore) | -895 | 184 |
| Adjusted EBITDA per order (INR) | -69 | 5 |
| Overheads as % of net order value | 12.2% | 4.5% |

1. **Overheads are the main gap.** They take 12.2% of Instamart's order value, against 4.5% at Blinkit.
2. **INR 30 per order may not be enough.** If overheads grow half as fast as order value, Instamart needs about INR 41 per order.
3. **Break-even takes time.** The base case needs 16 quarters and about INR 7,370 crore of further losses.
4. **No single fix closes the gap.** Three cost and margin levers together cover about 32% of the current loss.

## Forecast, published before results

Made on 23 December 2026 for Instamart's Q3 FY27 (October to December 2026):

| | Low | Base | High |
|---|---|---|---|
| Net order value (INR crore) | 7,122 | 7,253 | 7,583 |
| Adjusted EBITDA (INR crore) | -942 | -888 | -839 |

I will add the actual results and explain my misses once Swiggy reports.

## Dashboard

**Is Swiggy's plan on track?**

![Dashboard: is the plan on track](page_2_plan_test.png)

**What would it take to break even?**

![Dashboard: break-even simulator](page_3_simulator.png)

## What is in this repository

| File | Contents |
|---|---|
| [CFO_memo.pdf](CFO_memo.pdf) | Two-page memo with the verdict and recommendations |
| [BRD.pdf](BRD.pdf) | One-page requirements document |
| [breakeven_model.xlsx](breakeven_model.xlsx) | Excel model: scenarios, sensitivity, levers and forecast |
| [analysis.sql](analysis.sql) | SQLite view and queries that make the two companies comparable |
| [qc_quarterly.csv](qc_quarterly.csv) | Five quarters of data for both companies, with a source for each row |
| [Instamart Project.pbix](Instamart%20Project.pbix) | Power BI dashboard file |

## Method

1. Collected quarterly figures from Swiggy and Eternal shareholder letters.
2. Converted both companies to net order value, because Eternal no longer reports gross order value for Blinkit.
3. Calculated overheads as contribution minus adjusted EBITDA.
4. Tested Swiggy's stated target: INR 60,000 crore of annualised net order value and INR 30 of contribution per order.

## Limits

- Overheads are calculated, not reported. The letters do not split them.
- The two companies may classify costs differently, so the comparison is approximate.
- Instamart's net order value for Q2 and Q3 FY26 is derived from reported percentages.
- Net order value per order is held at INR 506 in every projection.
- Losses are adjusted EBITDA losses, not cash burn.

## Sources

- [Swiggy Q2 FY26 letter](https://www.swiggy.com/corporate/wp-content/uploads/2025/10/Q2-FY2026-Shareholder-letter.pdf)
- [Swiggy Q3 FY26 letter](https://www.swiggy.com/corporate/wp-content/uploads/2026/01/Q3-FY2026-Shareholder-letter.pdf)
- [Swiggy Q4 FY26 letter](https://www.swiggy.com/corporate/wp-content/uploads/2026/05/Q4-FY2026-Shareholder-letter.pdf)
- [Swiggy Q1 FY27 letter](https://www.swiggy.com/corporate/wp-content/uploads/2026/07/Q1-FY2027-Shareholder-letter.pdf)
- [Swiggy Q2 FY27 letter](https://www.swiggy.com/corporate/wp-content/uploads/2026/10/Q2-FY2027-Shareholder-letter.pdf)
- [Eternal Q2 FY27 letter](https://b.zmtcdn.com/investor-relations/Eternal_Limited_Shareholders_Letter_Q2FY27_Results.pdf)
