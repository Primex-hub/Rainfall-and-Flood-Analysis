-- Rainfall and Flood Susceptibility - SQL analysis
-- Dataset: data/raw/Pluvial_Flood_Dataset_Cleaned.xlsx
-- Author: Primex-hub | License: MIT
--
-- How to run:
--   1) Export the cleaned sheet to CSV (the notebook writes data/processed/flood_cleaned.csv).
--   2) Create the table below and set LOAD DATA INPATH to that CSV.
--   3) Run the queries top to bottom.
--
-- Notes:
--   * SUSCEP classes are provided by the dataset: No_Flood, Low, Moderate, High, Very_High.
--     The dataset does not document how they were derived; do not treat thresholds as ours.
--   * Data is synthetic/GIS-derived (see data/README.md).

CREATE DATABASE IF NOT EXISTS flood_db;
USE flood_db;

CREATE TABLE IF NOT EXISTS flood (
    X DOUBLE,
    Y DOUBLE,
    Slope DOUBLE,
    FA DOUBLE,
    Curvature DOUBLE,
    Aspect DOUBLE,
    TWI DOUBLE,
    Rainfall DOUBLE,
    Drainage DOUBLE,
    SUSCEP VARCHAR(20)
);

-- Replace with the absolute path to your CSV export on the MySQL server.
LOAD DATA INFILE '/absolute/path/to/data/processed/flood_cleaned.csv'
INTO TABLE flood
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Total records and missing-class check
SELECT COUNT(*) AS total_records,
       SUM(CASE WHEN SUSCEP IS NULL OR SUSCEP = '' THEN 1 ELSE 0 END) AS missing_suscep
FROM flood;

-- Flood susceptibility distribution
SELECT SUSCEP, COUNT(*) AS records
FROM flood
GROUP BY SUSCEP
ORDER BY FIELD(SUSCEP, 'No_Flood', 'Low', 'Moderate', 'High', 'Very_High');

-- Rainfall summary
SELECT COUNT(Rainfall) AS n,
       ROUND(AVG(Rainfall), 3) AS avg_rainfall,
       ROUND(MIN(Rainfall), 3) AS min_rainfall,
       ROUND(MAX(Rainfall), 3) AS max_rainfall,
       ROUND(STDDEV_SAMP(Rainfall), 3) AS sd_rainfall
FROM flood;

-- Average rainfall and slope by flood class
SELECT SUSCEP,
       COUNT(*) AS records,
       ROUND(AVG(Rainfall), 3) AS avg_rainfall,
       ROUND(AVG(Slope), 3) AS avg_slope
FROM flood
GROUP BY SUSCEP
ORDER BY FIELD(SUSCEP, 'No_Flood', 'Low', 'Moderate', 'High', 'Very_High');

-- Pearson correlation: Rainfall vs ordinal SUSCEP (No_Flood=0 .. Very_High=4)
SELECT
    ROUND(
        (COUNT(*) * SUM(x * y) - SUM(x) * SUM(y))
        / (SQRT(COUNT(*) * SUM(x * x) - POW(SUM(x), 2))
           * SQRT(COUNT(*) * SUM(y * y) - POW(SUM(y), 2))),
        6
    ) AS pearson_r
FROM (
    SELECT Rainfall AS x,
           FIELD(SUSCEP, 'No_Flood', 'Low', 'Moderate', 'High', 'Very_High') - 1 AS y
    FROM flood
    WHERE SUSCEP IS NOT NULL
) t;