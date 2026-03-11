SELECT f.year, f.fdi_inflows, g.gdp_per_capita, t.net_trade, c.carbon_emissions
FROM fdi_albania f
JOIN gdp_albania g ON f.year = g.year
JOIN trade_albania t ON f.year = t.year
JOIN carbon_albania c ON f.year = c.year;

-- 1. List all FDI inflows over the years
SELECT year, fdi_inflows
FROM fdi_albania
ORDER BY year;

-- 2. List GDP per capita over the years
SELECT year, gdp_per_capita
FROM gdp_albania
ORDER BY year;

-- 3 Relationship between FDI inflows and GDP per capita
SELECT 
. year AS year, 
    f.fdi_inflows AS fdi_inflows, 
    g.gdp_per_capita AS gdp_per_capita, 
    ROUND(f.fdi_inflows / g.gdp_per_capita, 4) AS fdi_to_gdp_ratio
FROM fdi_albania f
JOIN gdp_albania g ON f.year = g.year
ORDER BY f.year;

-- 4. Net trade trends over the years
SELECT year, net_trade
FROM trade_albania
ORDER BY year;

-- 5. Carbon emissions trends and comparison with GDP
SELECT c.year, c.carbon_emissions, g.gdp_per_capita
FROM carbon_albania c
JOIN gdp_albania g ON c.year = g.year
ORDER BY c.year;

-- 6. Periods of high FDI and corresponding GDP
SELECT f.year, f.fdi_inflows, g.gdp_per_capita
FROM fdi_albania f
JOIN gdp_albania g ON f.year = g.year
ORDER BY fdi_inflows DESC
LIMIT 5;

-- 7. Volatility of FDI inflows (year-over-year change)
SELECT year, fdi_inflows,
       fdi_inflows - LAG(fdi_inflows) OVER (ORDER BY year) AS fdi_change
FROM fdi_albania
ORDER BY year;

-- 8. Largest trade surpluses and deficits
-- Top 5 surpluses
SELECT year, net_trade
FROM trade_albania
ORDER BY net_trade DESC
LIMIT 5;
-- Top 5 deficits
SELECT year, net_trade
FROM trade_albania
ORDER BY net_trade ASC
LIMIT 5;

--9. Years where carbon emissions decreased while GDP increased
SELECT c1.year, c1.carbon_emissions AS current_carbon, c2.carbon_emissions AS prev_carbon, g.gdp_per_capita
FROM carbon_albania c1
JOIN carbon_albania c2 ON c1.year = c2.year + 1
JOIN gdp_albania g ON c1.year = g.year
WHERE c1.carbon_emissions < c2.carbon_emissions
ORDER BY c1.year;

-- 10. Long-term summary statistics for all indicators
SELECT 
    MIN(f.fdi_inflows) AS fdi_min, MAX(f.fdi_inflows) AS fdi_max,
    MIN(g.gdp_per_capita) AS gdp_min, MAX(g.gdp_per_capita) AS gdp_max,
    MIN(t.net_trade) AS trade_min, MAX(t.net_trade) AS trade_max,
    MIN(c.carbon_emissions) AS carbon_min, MAX(c.carbon_emissions) AS carbon_max
FROM fdi_albania f
JOIN gdp_albania g ON f.year = g.year
JOIN trade_albania t ON f.year = t.year
JOIN carbon_albania c ON f.year = c.year;

--Merge All CSV files
