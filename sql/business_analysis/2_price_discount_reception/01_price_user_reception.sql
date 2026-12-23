-- Business question 2.1
-- Relationship between game prices and user reception
-- Objective: Determine how the price of a game correlates with its user reception, measured by the positive review rate.

WITH price_data AS (
    SELECT app_id, price, positive_rate,
        CASE
            WHEN price <= 5 THEN '0-5'
            WHEN price <= 10 THEN '5-10'
            WHEN price <= 20 THEN '10-20'
            WHEN price <= 50 THEN '20-50'
            ELSE 'Above 50'
        END AS price_group
    FROM games
    WHERE price > 0 AND (positive + negative) > 0
)

SELECT price_group, COUNT(*) AS game_count, ROUND(AVG(positive_rate)::numeric, 4) AS avg_positive_rate, ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY positive_rate)::numeric, 4) AS median_positive_rate
FROM price_data
GROUP BY price_group
ORDER BY
    CASE price_group
        WHEN '0-5' THEN 1
        WHEN '5-10' THEN 2
        WHEN '10-20' THEN 3
        WHEN '20-50' THEN 4
        WHEN 'Above 50' THEN 5
    END;