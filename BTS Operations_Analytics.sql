-- ============================================================================
-- U.S. Airline Operations Analysis (2024-2025 BTS Data)
-- Entry-Level Data Analyst SQL Portfolio Project (SQLite / Standard SQL)
-- Sources: U.S. DOT Air Travel Consumer Report (Feb 2026) & BTS TranStats
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. SCHEMA SETUP (DDL)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS carriers_2025;
DROP TABLE IF EXISTS volume_cancellations_24_25;
DROP TABLE IF EXISTS yoy_nov_performance;
DROP TABLE IF EXISTS delay_causes_2025;

CREATE TABLE carriers_2025 (
    carrier_name        TEXT PRIMARY KEY,
    iata_code           TEXT NOT NULL,
    carrier_type        TEXT NOT NULL, -- Mainline, Regional, Ultra-Low-Cost
    on_time_pct         REAL NOT NULL, -- DOT <15 min arrival rate (decimal)
    late_15plus_pct     REAL NOT NULL,
    cancelled_pct       REAL NOT NULL,
    diverted_pct        REAL NOT NULL,
    avg_delay_min       REAL NOT NULL  -- Avg minutes per late arrival
);

CREATE TABLE volume_cancellations_24_25 (
    carrier_name        TEXT PRIMARY KEY,
    iata_code           TEXT NOT NULL,
    scheduled_flights   INTEGER NOT NULL,
    cancelled_flights   INTEGER NOT NULL
);

CREATE TABLE yoy_nov_performance (
    carrier_name        TEXT PRIMARY KEY,
    nov_2024_on_time    REAL NOT NULL,
    nov_2025_on_time    REAL NOT NULL,
    nov_2024_cancelled  REAL NOT NULL,
    nov_2025_cancelled  REAL NOT NULL
);

CREATE TABLE delay_causes_2025 (
    cause_category      TEXT PRIMARY KEY,
    share_of_delay_min  REAL NOT NULL, -- Share of 124.7M total delay minutes
    est_delay_min_m     REAL NOT NULL
);

-- ----------------------------------------------------------------------------
-- 2. DATA INGESTION (DML)
-- ----------------------------------------------------------------------------
INSERT INTO carriers_2025 VALUES
    ('Hawaiian Airlines',  'HA', 'Mainline',       0.8195, 0.1712, 0.0082, 0.0011, 53.0),
    ('Delta Air Lines',    'DL', 'Mainline',       0.7912, 0.1953, 0.0108, 0.0027, 73.3),
    ('SkyWest Airlines',   'OO', 'Regional',       0.7790, 0.2036, 0.0141, 0.0033, 83.9),
    ('Southwest Airlines', 'WN', 'Mainline',       0.7776, 0.2116, 0.0085, 0.0023, 57.0),
    ('United Airlines',    'UA', 'Mainline',       0.7765, 0.2123, 0.0082, 0.0030, 72.5),
    ('Spirit Airlines',    'NK', 'Ultra-Low-Cost', 0.7725, 0.2104, 0.0150, 0.0021, 74.4),
    ('Envoy Air',          'MQ', 'Regional',       0.7699, 0.2052, 0.0224, 0.0025, 63.3),
    ('Republic Airways',   'YX', 'Regional',       0.7577, 0.2079, 0.0326, 0.0018, 72.2),
    ('Alaska Airlines',    'AS', 'Mainline',       0.7575, 0.2276, 0.0121, 0.0028, 51.4),
    ('Allegiant Air',      'G4', 'Ultra-Low-Cost', 0.7446, 0.2477, 0.0047, 0.0030, 85.4),
    ('American Airlines',  'AA', 'Mainline',       0.7270, 0.2516, 0.0182, 0.0032, 83.3),
    ('JetBlue Airways',    'B6', 'Mainline',       0.7234, 0.2562, 0.0165, 0.0039, 76.1),
    ('Frontier Airlines',  'F9', 'Ultra-Low-Cost', 0.7068, 0.2737, 0.0177, 0.0018, 84.4),
    ('PSA Airlines',       'OH', 'Regional',       0.6896, 0.2621, 0.0458, 0.0025, 91.1);

INSERT INTO volume_cancellations_24_25 VALUES
    ('Southwest Airlines', 'WN', 2811304, 23571),
    ('Hawaiian Airlines',  'HA',  158614,  1482),
    ('Delta Air Lines',    'DL', 2035506, 20261),
    ('Allegiant Air',      'G4',  248109,  2633),
    ('United Airlines',    'UA', 1555722, 19005),
    ('Alaska Airlines',    'AS',  491407,  7785),
    ('JetBlue Airways',    'B6',  471695,  7560),
    ('American Airlines',  'AA', 1957959, 32931),
    ('Spirit Airlines',    'NK',  455618,  7925),
    ('Frontier Airlines',  'F9',  406689,  8343);

INSERT INTO yoy_nov_performance VALUES
    ('Delta Air Lines',    0.8863, 0.8085, 0.0003, 0.0170),
    ('Hawaiian Airlines',  0.8917, 0.7989, 0.0045, 0.0195),
    ('Southwest Airlines', 0.8689, 0.7836, 0.0034, 0.0173),
    ('Alaska Airlines',    0.8242, 0.7983, 0.0059, 0.0131),
    ('Spirit Airlines',    0.8539, 0.7672, 0.0028, 0.0229),
    ('United Airlines',    0.8242, 0.7803, 0.0030, 0.0149),
    ('Allegiant Air',      0.8408, 0.7609, 0.0006, 0.0081),
    ('American Airlines',  0.8283, 0.7476, 0.0064, 0.0212),
    ('JetBlue Airways',    0.8419, 0.7266, 0.0000, 0.0296),
    ('Frontier Airlines',  0.7674, 0.7431, 0.0086, 0.0199);

INSERT INTO delay_causes_2025 VALUES
    ('Late-Arriving Aircraft',         0.4000, 49.9),
    ('Air Carrier (Airline-Controlled)',0.3180, 39.7),
    ('National Aviation System (NAS)', 0.2160, 26.9),
    ('Extreme Weather',                0.0650,  8.1),
    ('Security',                       0.0013,  0.2);

-- ----------------------------------------------------------------------------
-- 3. ANALYTICAL QUERIES
-- ----------------------------------------------------------------------------

-- Q1: Filtering & Benchmark Comparison (SELECT, WHERE, CASE, ORDER BY)
-- Which carriers beat the 2025 DOT all-flight benchmark (76.42%)?
SELECT
    carrier_name,
    carrier_type,
    ROUND(on_time_pct * 100, 2) AS on_time_pct,
    ROUND((on_time_pct - 0.7642) * 100, 2) AS vs_benchmark_pp,
    CASE
        WHEN on_time_pct >= 0.7900 THEN 'Top Performer'
        WHEN on_time_pct >= 0.7642 THEN 'Above Benchmark'
        ELSE 'Below Benchmark'
    END AS performance_tier
FROM carriers_2025
ORDER BY on_time_pct DESC;

-- Q2: Segment Aggregation (GROUP BY, COUNT, AVG, MIN, MAX)
-- Compare average punctuality, cancellation rate, and delay severity by carrier type.
SELECT
    carrier_type,
    COUNT(*) AS carrier_count,
    ROUND(AVG(on_time_pct) * 100, 2) AS avg_on_time_pct,
    ROUND(AVG(cancelled_pct) * 100, 2) AS avg_cancelled_pct,
    ROUND(AVG(avg_delay_min), 1) AS avg_delay_min,
    ROUND(MIN(on_time_pct) * 100, 2) AS min_on_time_pct,
    ROUND(MAX(on_time_pct) * 100, 2) AS max_on_time_pct
FROM carriers_2025
GROUP BY carrier_type
ORDER BY avg_on_time_pct DESC;

-- Q3: Multi-Table LEFT JOIN & Derived Volume KPIs
-- Combine 2025 reliability with 2024-2025 flight volume and cancellation odds.
SELECT
    c.carrier_name,
    c.iata_code,
    c.carrier_type,
    ROUND(c.on_time_pct * 100, 2) AS on_time_2025_pct,
    v.scheduled_flights,
    v.cancelled_flights,
    (v.scheduled_flights - v.cancelled_flights) AS completed_flights,
    ROUND(v.cancelled_flights * 100.0 / v.scheduled_flights, 2) AS cancel_rate_24_25_pct,
    ROUND(v.scheduled_flights * 1.0 / v.cancelled_flights, 0) AS one_in_n_cancelled
FROM carriers_2025 c
LEFT JOIN volume_cancellations_24_25 v
    ON c.carrier_name = v.carrier_name
WHERE v.scheduled_flights IS NOT NULL
ORDER BY cancel_rate_24_25_pct ASC;

-- Q4: Common Table Expression (CTE) - Delay Frequency vs. Severity Check
-- Identify carriers with above-average delay duration (> 14-carrier mean).
WITH industry_avg AS (
    SELECT
        AVG(late_15plus_pct) AS mean_late_pct,
        AVG(avg_delay_min) AS mean_delay_min
    FROM carriers_2025
)
SELECT
    c.carrier_name,
    ROUND(c.late_15plus_pct * 100, 2) AS late_15plus_pct,
    ROUND(c.avg_delay_min, 1) AS avg_delay_min,
    ROUND(c.avg_delay_min - i.mean_delay_min, 1) AS diff_from_mean_min
FROM carriers_2025 c
CROSS JOIN industry_avg i
WHERE c.avg_delay_min > i.mean_delay_min
ORDER BY c.avg_delay_min DESC;

-- Q5: Window Functions (RANK() OVER PARTITION BY)
-- Rank carriers within each Carrier Type (Mainline, Regional, Ultra-Low-Cost).
SELECT
    carrier_type,
    RANK() OVER (PARTITION BY carrier_type ORDER BY on_time_pct DESC) AS segment_rank,
    carrier_name,
    ROUND(on_time_pct * 100, 2) AS on_time_pct,
    ROUND(avg_delay_min, 1) AS avg_delay_min
FROM carriers_2025
ORDER BY carrier_type, segment_rank;

-- Q6: Year-over-Year (Nov 2024 vs. Nov 2025) Performance Shift
-- Find which carriers experienced the steepest punctuality drop and cancel spike.
SELECT
    y.carrier_name,
    ROUND(y.nov_2024_on_time * 100, 2) AS nov_24_on_time_pct,
    ROUND(y.nov_2025_on_time * 100, 2) AS nov_25_on_time_pct,
    ROUND((y.nov_2025_on_time - y.nov_2024_on_time) * 100, 2) AS yoy_on_time_pp,
    ROUND((y.nov_2025_cancelled - y.nov_2024_cancelled) * 100, 2) AS yoy_cancel_pp
FROM yoy_nov_performance y
ORDER BY yoy_on_time_pp ASC;

-- Q7: Pareto / Cumulative Share of 2025 National Delay Minutes (Window SUM)
SELECT
    cause_category,
    ROUND(share_of_delay_min * 100, 2) AS share_pct,
    est_delay_min_m,
    ROUND(SUM(share_of_delay_min * 100) OVER (ORDER BY share_of_delay_min DESC), 2) AS cumulative_pct
FROM delay_causes_2025
ORDER BY share_of_delay_min DESC;