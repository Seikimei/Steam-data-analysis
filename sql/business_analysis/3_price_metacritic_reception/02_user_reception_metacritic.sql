-- Business question 3.2
-- Relationship between user reception and Metacritic reception
-- Objective: Determine how the user reception of a game correlates with its Metacritic reception, measured by the Metacritic score.

WITH score_data AS (
    SELECT app_id, positive_rate, metacritic_score,
        CASE
            WHEN metacritic_score BETWEEN 1 AND 49 THEN 'Below 50'
            WHEN metacritic_score BETWEEN 50 AND 59 THEN '50-59'
            WHEN metacritic_score BETWEEN 60 AND 69 THEN '60-69'
            WHEN metacritic_score BETWEEN 70 AND 79 THEN '70-79'
            WHEN metacritic_score BETWEEN 80 AND 89 THEN '80-89'
            WHEN metacritic_score BETWEEN 90 AND 100 THEN '90-100'
        END AS score_group
    FROM games
    WHERE metacritic_score <> 0 AND (positive + negative) > 0
)

SELECT score_group, COUNT(app_id) AS game_count, ROUND(AVG(positive_rate::NUMERIC), 4) AS avg_positive_rate, ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY positive_rate)::NUMERIC, 4) AS median_positive_rate
FROM score_data
GROUP BY score_group
ORDER BY 
	CASE score_group
		WHEN 'Below 50' THEN 1
		WHEN '50-59' THEN 2 
		WHEN '60-69' THEN 3
		WHEN '70-79' THEN 4
		WHEN '80-89' THEN 5
		WHEN '90-100' THEN 6
	END;
