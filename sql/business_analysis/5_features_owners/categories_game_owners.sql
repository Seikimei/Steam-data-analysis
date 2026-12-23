-- Business question 5
-- Relationship multiplayers, singleplayers, and family sharing games with the number of owners
-- Objective: Determine how the number of owners a game has correlates with its features, measured by multiplayer, singleplayer, and family sharing support.

WITH feature_flags AS (
    SELECT gc.app_id,
        MAX(CASE
            WHEN c.category_name = 'Single-player' THEN 1
            ELSE 0
        END) AS single_player,
        MAX(CASE
            WHEN c.category_name = 'Multi-player' THEN 1
            ELSE 0
        END) AS multi_player,
        MAX(CASE
            WHEN c.category_name = 'Family Sharing' THEN 1
            ELSE 0
        END) AS family_sharing
    FROM game_categories gc
    JOIN categories c ON gc.category_id = c.category_id
    WHERE c.category_name IN ('Single-player', 'Multi-player', 'Family Sharing')
    GROUP BY gc.app_id
),

owner_analysis AS (
    SELECT g.app_id, g.estimated_owners_midpoint, COALESCE(ff.single_player, 0) AS single_player, COALESCE(ff.multi_player, 0) AS multi_player, COALESCE(ff.family_sharing, 0) AS family_sharing
    FROM games g
    LEFT JOIN feature_flags ff ON g.app_id = ff.app_id
    WHERE g.estimated_owners_midpoint IS NOT NULL
),

combination_data AS (
    SELECT app_id, estimated_owners_midpoint,
        CASE
            WHEN single_player = 1
             AND multi_player = 0
             AND family_sharing = 0
                THEN 'Single-player only'

            WHEN single_player = 0
             AND multi_player = 1
             AND family_sharing = 0
                THEN 'Multi-player only'

            WHEN single_player = 0
             AND multi_player = 0
             AND family_sharing = 1
                THEN 'Family Sharing only'

            WHEN single_player = 1
             AND multi_player = 1
             AND family_sharing = 0
                THEN 'Single-player + Multi-player'

            WHEN single_player = 1
             AND multi_player = 0
             AND family_sharing = 1
                THEN 'Single-player + Family Sharing'

            WHEN single_player = 0
             AND multi_player = 1
             AND family_sharing = 1
                THEN 'Multi-player + Family Sharing'

            WHEN single_player = 1
             AND multi_player = 1
             AND family_sharing = 1
                THEN 'All three features'

            WHEN single_player = 0
             AND multi_player = 0
             AND family_sharing = 0
                THEN 'None of the three'
        END AS feature_combination
    FROM owner_analysis
)

SELECT feature_combination, COUNT(DISTINCT app_id) AS game_count, ROUND(AVG(estimated_owners_midpoint)::NUMERIC, 2) AS avg_owners, ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY estimated_owners_midpoint)::NUMERIC, 2) AS median_owners
FROM combination_data
GROUP BY feature_combination
ORDER BY avg_owners DESC;