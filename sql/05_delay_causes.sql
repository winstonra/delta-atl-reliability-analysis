CREATE OR REPLACE TABLE route_cause_share AS
SELECT
    DEST,
    SUM(CARRIER_DELAY + WEATHER_DELAY + NAS_DELAY + SECURITY_DELAY + LATE_AIRCRAFT_DELAY) AS total_min,
    ROUND(100 * SUM(CARRIER_DELAY)       / total_min, 1) AS carrier_pct,
    ROUND(100 * SUM(WEATHER_DELAY)       / total_min, 1) AS weather_pct,
    ROUND(100 * SUM(NAS_DELAY)           / total_min, 1) AS nas_pct,
    ROUND(100 * SUM(SECURITY_DELAY)      / total_min, 1) AS security_pct,
    ROUND(100 * SUM(LATE_AIRCRAFT_DELAY) / total_min, 1) AS late_aircraft_pct
FROM dl_atl
WHERE DEST IN (SELECT DEST FROM flagged_routes)
GROUP BY DEST;


CREATE OR REPLACE TABLE hub_cause_share AS
SELECT
    SUM(CARRIER_DELAY + WEATHER_DELAY + NAS_DELAY + SECURITY_DELAY + LATE_AIRCRAFT_DELAY) AS total_min,
    ROUND(100 * SUM(CARRIER_DELAY)       / total_min, 1) AS carrier_pct,
    ROUND(100 * SUM(WEATHER_DELAY)       / total_min, 1) AS weather_pct,
    ROUND(100 * SUM(NAS_DELAY)           / total_min, 1) AS nas_pct,
    ROUND(100 * SUM(SECURITY_DELAY)      / total_min, 1) AS security_pct,
    ROUND(100 * SUM(LATE_AIRCRAFT_DELAY) / total_min, 1) AS late_aircraft_pct
FROM dl_atl;

SELECT * FROM hub_cause_share;

SELECT
    r.DEST,
    ROUND(r.carrier_pct       - h.carrier_pct, 1)       AS carrier_excess,
    ROUND(r.weather_pct       - h.weather_pct, 1)       AS weather_excess,
    ROUND(r.nas_pct           - h.nas_pct, 1)           AS nas_excess,
    ROUND(r.security_pct      - h.security_pct, 1)      AS security_excess,
    ROUND(r.late_aircraft_pct - h.late_aircraft_pct, 1) AS late_aircraft_excess
FROM route_cause_share AS r
CROSS JOIN hub_cause_share AS h
ORDER BY r.DEST;