-- Business question 6
-- Analyzing release trends over the years
-- Objective: Understand how the number of games released has changed over time.

SELECT release_year, COUNT(DISTINCT app_id) AS game_count
FROM games
WHERE release_year IS NOT NULL
GROUP BY release_year
ORDER BY release_year;
