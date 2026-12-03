-- Query 1: Urban vs. Rural Margin Tiers

SELECT
    urban_rural,
    CASE
        WHEN operating_margin > 0.05 THEN '1. Profitable (>5%)'
        WHEN operating_margin >= 0.00 THEN '2. Break-Even (0% to 5%)'
        ELSE '3. Distressed (<0%)'
    END AS margin_tier,
    COUNT(*) AS hospital_count,
    ROUND(MEDIAN(operating_margin) * 100, 2) AS median_margin_pct,
    ROUND(AVG(cost_to_charge_ratio), 3) AS avg_cost_to_charge,
    ROUND(MEDIAN(cost_per_discharge), 0) AS median_cost_per_discharge
FROM df_clean
WHERE urban_rural IN ('Urban', 'Rural')
GROUP BY urban_rural, margin_tier
ORDER BY urban_rural, margin_tier;

-- Query 2: State-Level Facility Ranking

WITH ranked_hospitals AS (
    SELECT
        state,
        hospital_name,
        urban_rural,
        beds,
        ROUND(operating_margin * 100, 2) AS operating_margin_pct,
        ROUND(cost_per_discharge, 0) AS cost_per_discharge,
        RANK() OVER (PARTITION BY state ORDER BY operating_margin DESC) AS state_rank
    FROM df_clean
)
SELECT *
FROM ranked_hospitals
WHERE state_rank <= 3
ORDER BY state, state_rank;
