# Airline_Analytics
Data used in the analysis was obtained from publicly available sources.

U.S. Airline Operations & Envoy Air IROPS Analytics Portfolio (2024–2025 BTS Data)
An entry-level data analytics portfolio analyzing U.S. domestic airline reliability, cancellation risk, delay root causes, and regional hub irregular operations (IROPS) using real U.S. Bureau of Transportation Statistics (BTS) and U.S. Department of Transportation (DOT) datasets.

Key Analytical Findings at a Glance
1. 2025 U.S. Airline On-Time & Delay Severity (DOT Table 1D)
 Late-Arriving Aircraft caused 40.0% (49.9M minutes) of all 2025 U.S. arrival delay minutes, ahead of Air Carrier Delays (31.8%, covering crew and maintenance), National Aviation System / ATC (21.6%), and Extreme Weather (6.5%).
Frequency vs. Severity: Alaska Airlines arrived late more often than Delta (22.76% vs. 19.53%), yet averaged the shortest delays (51.4 min vs. Delta's 73.3 min and PSA's 91.1 min).

2. 2024–2025 Cancellation Spread & Nov YoY Shift
Across 14,080,680 domestic departures in 2024–2025 (1.41% US average, 1 in 71 flights), Southwest Airlines posted the lowest major-carrier cancellation rate (0.84%, 1 in 119 flights), while Frontier Airlines had the highest (2.05%, 1 in 49 flights).
Between November 2024 and November 2025, average on-time arrival across 10 major carriers dropped 7.13 percentage points (84.28% to 77.15%) as NAS/ATC delays increased.
Operational Note: Spirit Airlines ceased operations on May 2, 2026, and Hawaiian Airlines merged under Alaska Airlines' single operating certificate in October 2025.

3. Envoy Air (MQ) IROPS, Misconnect Exposure & Hub Feed
Outperforming Parent Mainline: Envoy Air posted a 76.99% on-time arrival rate in 2025 (+4.29 pp ahead of parent American Airlines at 72.70% and +8.03 pp ahead of sister regional PSA Airlines at 68.96%).
IROPS & Misconnect Exposure: Envoy's total 2025 IROPS disruption rate was 23.01% (⁠20.52%⁠ late + ⁠2.24%⁠ cancelled + ⁠0.25%⁠ diverted). Late arrivals averaged 63.3 minutes—20 minutes shorter than American (83.3 min), though still above a standard 45-minute hub minimum connection time (MCT).
Hub & Spoke Concentration: Envoy carries 11.36% of all passengers at DFW (7.98M), 8.46% at ORD (5.93M), and 5.83% at MIA (1.70M), while providing 100% of scheduled service at spokes like CMI (167k passengers).
Data Boundary: BTS publishes carrier-level IROPS and national crew/maintenance cause splits (⁠31.8%⁠ Air Carrier delay), whereas PNR-level passenger misconnects and internal crew rosters are proprietary.

Repository Files & Skills Demonstrated
Bts_airline_operations_analysis.xlsx - Excel / Google Sheets
Dynamic KPI cards, INDEX/MATCH, AVERAGEIF, COUNTIF, RANK, IF tiering, descriptive stats, and charts
Bts_airline_operations_analysis.sql - SQL (SQLite)
Relational DDL/DML, CASE tiering, GROUP BY, LEFT JOIN, WITH CTEs, RANK() OVER, and Pareto SUM() OVER

Data Sources
U.S. Bureau of Transportation Statistics — Airline On-Time Tables
BTS TranStats — Airline On-Time Statistics & Delay Causes
BTS TranStats — Airport Carrier Shares (DFW, ORD, MIA, CMI, BMI)
AirAdvisor — 2025 North American Airline Late Arrivals (citing U.S. DOT ATCR Feb 2026)
DelayGuard — U.S. Airline Cancellation Rates 2024–2025 (citing BTS)
Saily — Most On-Time U.S. Airlines (citing BTS Nov 2024–2025)
