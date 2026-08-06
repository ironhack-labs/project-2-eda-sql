SELECT 
    cycle, ((MAX(date_num)) - (MIN(date_num))) AS Cycle_Time
FROM UR3_Clean_Data
GROUP BY cycle
ORDER BY cycle;