CREATE TABLE teams (
team_id INTEGER PRIMARY KEY,
team_name TEXT NOT NULL UNIQUE,
city TEXT NOT NULL,
coach TEXT NOT NULL
);

CREATE TABLE players (
player_id INTEGER PRIMARY KEY,
player_name TEXT NOT NULL,
age INTEGER NOT NULL,
role TEXT NOT NULL,
jersey_number INTEGER NOT NULL,
team_id INTEGER NOT NULL,
FOREIGN KEY (team_id) REFERENCES teams(team_id),
UNIQUE(team_id, jersey_number)
);

CREATE TABLE matches (
match_id INTEGER PRIMARY KEY,
match_date TEXT NOT NULL,
venue TEXT NOT NULL,
home_team_id INTEGER NOT NULL,
away_team_id INTEGER NOT NULL,
home_score INTEGER NOT NULL,
away_score INTEGER NOT NULL,
CHECK (home_team_id <> away_team_id),
FOREIGN KEY (home_team_id) REFERENCES teams(team_id),
FOREIGN KEY (away_team_id) REFERENCES teams(team_id)
);