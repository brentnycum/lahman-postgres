# The Lahman Baseball Database (PostgreSQL)

Conversion of the Lahman Baseball Database structure to PostgreSQL.

## Changes

Postgres doesn't like columns that begin with numbers without switching to quoted column names. So all `2B` and `3B` columns have been converted to `H2B` and `H3B`.

## Importing

Download the latest CSV and import.

```sql
COPY AllstarFull FROM '/path/to/AllstarFull.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Appearances FROM '/path/to/Appearances.csv' WITH CSV HEADER DELIMITER AS ',';
COPY AwardsManagers FROM '/path/to/AwardsManagers.csv' WITH CSV HEADER DELIMITER AS ',';
COPY AwardsPlayers FROM '/path/to/AwardsPlayers.csv' WITH CSV HEADER DELIMITER AS ',';
COPY AwardsShareManagers FROM '/path/to/AwardsShareManagers.csv' WITH CSV HEADER DELIMITER AS ',';
COPY AwardsSharePlayers FROM '/path/to/AwardsSharePlayers.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Batting FROM '/path/to/Batting.csv' WITH CSV HEADER DELIMITER AS ',';
COPY BattingPost FROM '/path/to/BattingPost.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Fielding FROM '/path/to/Fielding.csv' WITH CSV HEADER DELIMITER AS ',';
COPY FieldingOF FROM '/path/to/FieldingOF.csv' WITH CSV HEADER DELIMITER AS ',';
COPY FieldingPost FROM '/path/to/FieldingPost.csv' WITH CSV HEADER DELIMITER AS ',';
COPY HallOfFame FROM '/path/to/HallOfFame.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Managers FROM '/path/to/Managers.csv' WITH CSV HEADER DELIMITER AS ',';
COPY ManagersHalf FROM '/path/to/ManagersHalf.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Master (playerID,birthYear,birthMonth,birthDay,birthCountry,birthState,birthCity,deathYear,deathMonth,deathDay,deathCountry,deathState,deathCity,nameFirst,nameLast,nameGiven,weight,height,bats,throws,debut,finalGame,retroID,bbrefID) FROM '/path/to/Master.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Pitching FROM '/path/to/Pitching.csv' WITH CSV HEADER DELIMITER AS ',';
COPY PitchingPost FROM '/path/to/PitchingPost.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Salaries FROM '/path/to/Salaries.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Schools FROM '/path/to/Schools.csv' WITH CSV HEADER DELIMITER AS ',';
COPY SchoolsPlayers FROM '/path/to/SchoolsPlayers.csv' WITH CSV HEADER DELIMITER AS ',';
COPY SeriesPost FROM '/path/to/SeriesPost.csv' WITH CSV HEADER DELIMITER AS ',';
COPY Teams FROM '/path/to/Teams.csv' WITH CSV HEADER DELIMITER AS ',';
COPY TeamsFranchises FROM '/path/to/TeamsFranchises.csv' WITH CSV HEADER DELIMITER AS ',';
COPY TeamsHalf FROM '/path/to/TeamsHalf.csv' WITH CSV HEADER DELIMITER AS ',';
```

## Things To Do

 * Optimize, database needs more indexes.
 * Create advanced statistics table instead of calculating for each query (things like ISO, FIP, etc).

## Copyright Notice & Limited Use License

This database is copyright 1996-2013 by Sean Lahman.

This work is licensed under a Creative Commons Attribution-ShareAlike 3.0 Unported License. For details see: http://creativecommons.org/licenses/by-sa/3.0/


For licensing information or further information, contact Sean Lahman
at: seanlahman@gmail.com
