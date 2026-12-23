-- Business question 2.2
-- Relationship between game discounts and user reception
-- Objective: Determine how the discount of a game correlates with its user reception, measured by the positive review rate.

WITH discount_data AS (
    SELECT app_id, discount,positive_rate,
        CASE
            WHEN discount = 0 THEN 'No Discount'
            WHEN discount <= 10 THEN '1-10%'
            WHEN discount <= 25 THEN '11-25%'
            WHEN discount <= 50 THEN '26-50%'
            WHEN discount <= 75 THEN '51-75%'
            WHEN discount <= 100 THEN '76-100%'
        END AS discount_group
    FROM games
    WHERE price > 0 AND (positive + negative) > 0
)

SELECT discount_group, COUNT(*) AS game_count, ROUND(AVG(positive_rate)::numeric, 4) AS avg_positive_rate, ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY positive_rate)::numeric, 4) AS median_positive_rate
FROM discount_data
GROUP BY discount_group
ORDER BY
    CASE discount_group
		WHEN 'No Discount' THEN 1
        WHEN '1-10%' THEN 2
		WHEN '11-25%' THEN 3
		WHEN '26-50%' THEN 4
		WHEN '51-75%' THEN 5
		WHEN '76-100%' THEN 6
    END;