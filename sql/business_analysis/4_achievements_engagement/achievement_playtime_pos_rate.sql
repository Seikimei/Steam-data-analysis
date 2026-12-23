-- Business question 4
-- Relationship between achievements and engagement metrics
-- Objective: Determine how the number of achievements a game has correlates with its engagement metrics, measured by average playtime and user reception.

WITH achievement_data AS (
    SELECT app_id, achievements, average_playtime_forever, positive_rate,
        CASE
            WHEN achievements = 0 THEN 'No Achievements'
            WHEN achievements BETWEEN 1 AND 10 THEN '1-10'
            WHEN achievements BETWEEN 11 AND 25 THEN '11-25'
            WHEN achievements BETWEEN 26 AND 50 THEN '26-50'
            WHEN achievements BETWEEN 51 AND 100 THEN '51-100'
            WHEN achievements > 100 THEN 'Above 100'
        END AS achievement_group
    FROM games
    WHERE achievements IS NOT NULL
      AND average_playtime_forever IS NOT NULL
      AND positive_rate IS NOT NULL
      AND achievements >= 0
      AND average_playtime_forever >= 0
)

SELECT achievement_group, COUNT(DISTINCT app_id) AS game_count, ROUND(AVG(average_playtime_forever)::NUMERIC, 2) AS avg_playtime, ROUND(AVG(positive_rate)::NUMERIC, 4) AS avg_positive_rate
FROM achievement_data
GROUP BY achievement_group
ORDER BY
    CASE achievement_group
        WHEN 'No Achievements' THEN 1
        WHEN '1-10' THEN 2
        WHEN '11-25' THEN 3
        WHEN '26-50' THEN 4
        WHEN '51-100' THEN 5
        WHEN 'Above 100' THEN 6
    END;