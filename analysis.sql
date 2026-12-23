-- Quick commerce profitability: Instamart vs Blinkit
-- Database: SQLite. Load data/qc_quarterly.csv as a table named qc_quarterly.
-- Money is in INR crore, orders are in million. 1 crore = 10 million.

-- 0. Import clean-up: turn empty text into NULL (safe to run more than once)
UPDATE qc_quarterly SET
  gov_cr          = NULLIF(gov_cr, ''),
  nov_pct_gov     = NULLIF(nov_pct_gov, ''),
  contribution_cr = NULLIF(contribution_cr, '');

-- 1. Data check: expect 5 quarters for each brand
SELECT brand, COUNT(*) AS quarters, MIN(quarter_end) AS first_quarter, MAX(quarter_end) AS last_quarter
FROM qc_quarterly
GROUP BY brand;

-- 2. Clean view: puts both companies on net order value (NOV)
--    Swiggy reports contribution as % of GOV, Eternal as % of NOV,
--    so contribution is first converted to INR crore on the right base.
DROP VIEW IF EXISTS qc_clean;

CREATE VIEW qc_clean AS
WITH base AS (
  SELECT *, CAST(COALESCE(nov_cr, gov_cr * nov_pct_gov / 100.0) AS REAL) AS nov_use
  FROM qc_quarterly
), calc AS (
  SELECT *, CAST(COALESCE(contribution_cr, contribution_pct / 100.0 *
    CASE contribution_base WHEN 'GOV' THEN gov_cr ELSE nov_use END) AS REAL) AS contribution_use
  FROM base
)
SELECT brand, fy_quarter, quarter_end, nov_use, orders_mn, dark_stores, adj_ebitda_cr,
  nov_use * 10 / orders_mn          AS net_aov_inr,
  contribution_use * 10 / orders_mn AS contribution_per_order,
  adj_ebitda_cr * 10.0 / orders_mn  AS ebitda_per_order,
  100.0 * adj_ebitda_cr / nov_use   AS ebitda_pct_nov,
  contribution_use - adj_ebitda_cr  AS costs_below_contribution
FROM calc;

-- 3. Growth: how fast is each brand growing?
SELECT brand, fy_quarter,
  ROUND(100.0 * (nov_use / LAG(nov_use, 1) OVER w - 1), 1) AS nov_qoq_pct,
  ROUND(100.0 * (nov_use / LAG(nov_use, 4) OVER w - 1), 1) AS nov_yoy_pct
FROM qc_clean
WINDOW w AS (PARTITION BY brand ORDER BY quarter_end)
ORDER BY brand, quarter_end;
-- Finding: in Q2 FY27 Blinkit grew 79.3% year on year and Instamart 34.8%.
-- The larger business is growing more than twice as fast.

-- 4. Gap: how far is Instamart from Blinkit on each order?
SELECT i.fy_quarter,
  ROUND(i.ebitda_per_order, 1) AS instamart_per_order,
  ROUND(b.ebitda_per_order, 1) AS blinkit_per_order,
  ROUND(100 * i.costs_below_contribution / i.nov_use, 1) AS instamart_overhead_pct,
  ROUND(100 * b.costs_below_contribution / b.nov_use, 1) AS blinkit_overhead_pct
FROM qc_clean i
JOIN qc_clean b ON b.quarter_end = i.quarter_end AND b.brand = 'Blinkit'
WHERE i.brand = 'Instamart'
ORDER BY i.quarter_end;
-- Finding: in Q2 FY27 Instamart lost INR 68.7 per order while Blinkit earned INR 4.6.
-- Overheads took 12.2% of Instamart's order value against 4.5% of Blinkit's.
