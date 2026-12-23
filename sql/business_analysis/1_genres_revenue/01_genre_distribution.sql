-- Business Question 1.1
-- Game Genres Distribution
-- Objective: Identify the most common game genres.

SELECT ge.genre_name, COUNT(DISTINCT g.app_id) AS game_count
FROM games g
JOIN game_genres gg ON g.app_id = gg.app_id
JOIN genres ge ON ge.genre_id = gg.genre_id
GROUP BY ge.genre_name
ORDER BY game_count DESC