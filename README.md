# Hospital-Operating-Margin-Analysis

An end to end healthcare financial analytic study evaluating 5700 CMS Hospital Provider Cost Reporting filings across US states and territories. Using Python and SQL, I cleaned revenue and expense statements, designed operating margin, cost to charge ratio, and cost per discharge metrics, and segmented hospitals by profitability and urban/rural status. The finding are presented in an Tableau dashboard with state level margin mapping, urban rural cost benchmarks, and economies of scale modeling. 

**[Live Interactive Tableau Dashboard](https://public.tableau.com:9443/views/USHospitalOperatingMarginCostEfficiencyAnalysis/U_S_HospitalOperatingMarginCostEfficiencyAnalysis?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

## Tools & Methodology
* **Python:** Standardized 5,700 CMS Hospital Provider Cost Report records, removed currency strings, filtered zero denominator and reporting outliers, and created three financial KPIs: Operating Margin (%), Cost to Charge Ratio, and Cost per Discharge.
* **SQL:** Used `CASE` segmentation and window functions (`RANK() OVER`) to classify facilities into profitability tiers (*Profitable >5%*, *Break-Even 0–5%*, and *Distressed <0%*) and benchmark urban versus rural performance across states.
* **Tableau:** Built a 4 view dashboard featuring a KPI summary, urban versus rural cost to charge benchmarks, a state level diverging operating margin map, and an economies of scale scatter plot.

## Financial Findings
* **Industry Benchmarks:** Across all 5,700 filings, hospitals recorded a **14.2%** median operating margin and a **$35,533.89** weighted cost per discharge, while **1,232 unique hospitals** (22.0% of filings) operated with negative operating margins.
* **Strong Economies of Scale:** Low-volume hospitals (<1,000 annual discharges; 2,262 filings) faced a median cost per discharge of **$87,653**, with **37.1%** operating at a loss. Once volume reached 1,000–4,999 discharges, median cost per discharge fell by two-thirds to **$28,654** and distress dropped to **16.1%**.
* **Rural Margin & Cost Pressure:** Rural hospitals posted a higher average cost to charge ratio (**0.42** vs. **0.34** for urban facilities) and nearly double the median cost per discharge (**$58,444** vs. **$29,569**), resulting in a lower median operating margin (**12.6%** vs. **15.5%**) and a **24.3%** distress rate.
* **Geographic Reimbursement Gaps:** Median operating margins ranged from **+27.9%** in Utah and **+23.5%** in North Carolina down to **-0.2%** in Kansas, where half of analyzed facilities reported negative margins.
