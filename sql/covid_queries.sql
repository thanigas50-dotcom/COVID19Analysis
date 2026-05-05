-- SQL Query 1 — Total Global Cases
SELECT 
    SUM(confirmed) AS total_confirmed,
    SUM(deaths) AS total_deaths,
    SUM(recovered) AS total_recovered,
    ROUND(SUM(deaths)/SUM(confirmed)*100, 2) AS death_rate_pct
FROM system.covid19
WHERE report_date = (SELECT MAX(report_date) FROM system.covid19);
-- SQL Query 2 — Top 10 Countries
SELECT country,
    SUM(confirmed) AS total_confirmed,
    SUM(deaths) AS total_deaths,
    ROUND(SUM(deaths)/SUM(confirmed)*100, 2) AS death_rate
FROM system.covid19
WHERE report_date = (SELECT MAX(report_date) FROM system.covid19)
GROUP BY country
ORDER BY total_confirmed DESC
FETCH FIRST 10 ROWS ONLY;
-- SQL Query 3 — Cases by WHO Region
SELECT who_region,
    SUM(confirmed) AS confirmed,
    SUM(deaths) AS deaths,
    SUM(recovered) AS recovered,
    ROUND(SUM(deaths)/SUM(confirmed)*100,2) AS death_rate_pct
FROM system.covid19
WHERE report_date = (SELECT MAX(report_date) FROM system.covid19)
GROUP BY who_region
ORDER BY confirmed DESC;
-- SQL Query 4 — CTE: Monthly Growth
WITH monthly_cases AS (
    SELECT 
        TRUNC(report_date, 'MM') AS month,
        SUM(confirmed) AS total_confirmed
    FROM system.covid19
    GROUP BY TRUNC(report_date, 'MM')
)
SELECT 
    month,
    total_confirmed,
    LAG(total_confirmed) OVER (ORDER BY month) AS prev_month,
    total_confirmed - LAG(total_confirmed) OVER (ORDER BY month) AS new_cases
FROM monthly_cases
ORDER BY month;
-- SQL Query 5 — Window Function: Country Rank by Region
SELECT country, who_region,
    SUM(confirmed) AS total_confirmed,
    RANK() OVER (PARTITION BY who_region ORDER BY SUM(confirmed) DESC) AS rank_in_region
FROM system.covid19
WHERE report_date = (SELECT MAX(report_date) FROM system.covid19)
GROUP BY country, who_region
ORDER BY who_region, rank_in_region;
