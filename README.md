# Statspitch - SQLite Internship Task 1

## Project overview
A beginner sports database built with SQLite and DB Browser for SQLite. It stores teams, players and match results.

## Database design
- `teams`: one row per team; primary key is `team_id`.
- `players`: one row per player; primary key is `player_id`; `team_id` is a foreign key to `teams`.
- `matches`: one row per match; primary key is `match_id`; `home_team_id` and `away_team_id` are foreign keys to `teams`.

## Sample data
- 6 teams
- 30 players (5 per team)
- 10 matches

## Files
- `schema.sql` creates the three tables and their constraints.
- `seed.sql` inserts sample records.
- `queries.sql` contains 8 commented example queries.
- `statspitch.db` is the database file created by running the SQL scripts in DB Browser.

## How to run in DB Browser for SQLite
1. Open DB Browser and create a database named `statspitch.db`.
2. Open the Execute SQL tab.
3. Open `schema.sql`, execute it, then click **Write Changes**.
4. Open `seed.sql`, execute it, then click **Write Changes**.
5. Open `queries.sql` and execute queries individually (highlight one query at a time).
6. Use **Browse Data** to inspect the `teams`, `players` and `matches` tables.
7. Save a screenshot showing the database tables and query results.

## COUNT and MAX
The queries include `COUNT(*)` to count matches at each venue and `MAX(home_score)` to find the highest home-team score recorded.

## Screenshot
Add your own screenshot from DB Browser here, for example `screenshot.png`. Do not use a mock screenshot; capture the actual application after running the database.
