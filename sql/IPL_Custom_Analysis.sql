-- IPL Performance Analytics
-- Custom SQL Analysis

-- 1. Team-wise wins
SELECT
    winner AS team,
    COUNT(*) AS matches_won
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY matches_won DESC;


-- 2. Top 10 batsmen by total runs
SELECT
    batter,
    SUM(batsman_runs) AS total_runs,
    COUNT(DISTINCT match_id) AS matches_played
FROM deliveries
GROUP BY batter
ORDER BY total_runs DESC
LIMIT 10;


-- 3. Top 10 bowlers by wickets
SELECT
    bowler,
    SUM(is_bowler_wicket) AS wickets,
    COUNT(DISTINCT match_id) AS matches_played
FROM deliveries
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;


-- 4. Toss decision and match-winning relationship
SELECT
    toss_decision,
    COUNT(*) AS total_matches,
    SUM(
        CASE
            WHEN toss_winner = winner THEN 1
            ELSE 0
        END
    ) AS matches_won_after_toss
FROM matches
WHERE winner IS NOT NULL
GROUP BY toss_decision;


-- 5. Season-wise total runs
SELECT
    m.season,
    SUM(d.total_runs) AS total_runs
FROM matches m
JOIN deliveries d
    ON m.id = d.match_id
GROUP BY m.season
ORDER BY m.season;


-- 6. Player of the Match awards
SELECT
    player_of_match,
    COUNT(*) AS awards
FROM matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY awards DESC
LIMIT 10;


-- 7. Runs by match phase
SELECT
    phase,
    SUM(total_runs) AS total_runs,
    COUNT(*) AS deliveries
FROM deliveries
GROUP BY phase
ORDER BY total_runs DESC;


-- 8. Total matches in each season
SELECT
    season,
    COUNT(*) AS total_matches
FROM matches
GROUP BY season
ORDER BY season;
