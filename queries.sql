-- Display all teams
SELECT * FROM teams;

--Display players belonging to mumbai tigers
SELECT p.player_name, p.role, t.team_name
FROM players p
JOIN teams t ON p.team_id = t.team_id
WHERE t.team_name = 'Mumbai Tigers';

-- Display every player along with their team
SELECT p.player_name, p.age, p.role, t.team_name
FROM players p
JOIN teams t ON p.team_id = t.team_id;

--Display matches played at Wankhede Stadium
SELECT * FROM matches WHERE venue = 'Wankhede Stadium'

--Show match details with home and away team nsmes
SELECT m.match_date,
home.team_name AS home_team,
m.home_score,
away.team_name AS away_name,
m.away_score
FROM matches m
JOIN teams home ON m.home_team_id = home.team_id
JOIN teams away ON m.away_team_id = away.team_id;

--Count the number of players in each team
SELECT t.team_name,
COUNT(p.player_id) AS total_players
FROM teams t
LEFT JOIN players p ON t.team_id = p.team_id
GROUP BY t.team_id, t.team_name;

-- Count matches at every venue
SELECT venue,
       COUNT(*) AS total_matches
FROM matches
GROUP BY venue;

-- Find the maximum home-team score
SELECT MAX(home_score) AS highest_score
FROM matches;

