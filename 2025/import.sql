-- Auto-generated \copy commands
\set ON_ERROR_STOP on

\copy allstarfull (playerID, yearID, gameNum, gameID, teamID, lgID, GP, startingPos) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/AllstarFull.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy appearances (yearID, teamID, lgID, playerID, G_all, GS, G_batting, G_defense, G_p, G_c, G_1b, G_2b, G_3b, G_ss, G_lf, G_cf, G_rf, G_of, G_dh, G_ph, G_pr) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Appearances.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy awardsmanagers (playerID, awardID, yearID, lgID, tie, notes) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/AwardsManagers.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy awardsplayers (playerID, awardID, yearID, lgID, tie, notes) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/AwardsPlayers.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy awardssharemanagers (awardID, yearID, lgID, playerID, pointsWon, pointsMax, votesFirst) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/AwardsShareManagers.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy awardsshareplayers (awardID, yearID, lgID, playerID, pointsWon, pointsMax, votesFirst) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/AwardsSharePlayers.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy batting (playerID, yearID, stint, teamID, lgID, G, AB, R, H, "2B", "3B", HR, RBI, SB, CS, BB, SO, IBB, HBP, SH, SF, GIDP) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Batting.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy battingpost (yearID, round, playerID, teamID, lgID, G, AB, R, H, "2B", "3B", HR, RBI, SB, CS, BB, SO, IBB, HBP, SH, SF, GIDP) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/BattingPost.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy collegeplaying (playerID, schoolID, yearID) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/CollegePlaying.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy fielding (playerID, yearID, stint, teamID, lgID, POS, G, GS, InnOuts, PO, A, E, DP, PB, WP, SB, CS, ZR) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Fielding.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy fieldingof (playerID, yearID, stint, Glf, Gcf, Grf) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/FieldingOF.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy fieldingofsplit (playerID, yearID, stint, teamID, lgID, POS, G, GS, InnOuts, PO, A, E, DP, PB, WP, SB, CS, ZR) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/FieldingOFSplit.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy fieldingpost (playerID, yearID, teamID, lgID, round, POS, G, GS, InnOuts, PO, A, E, DP, TP, PB, SB, CS) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/FieldingPost.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy halloffame (playerID, yearID, votedBy, ballots, needed, votes, inducted, category, needed_note) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/HallOfFame.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy homegames (yearkey, leaguekey, teamkey, parkkey, spanfirst, spanlast, games, openings, attendance) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/HomeGames.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy managers (playerID, yearID, teamID, lgID, inseason, G, W, L, rank, plyrMgr) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Managers.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy managershalf (playerID, yearID, teamID, lgID, inseason, half, G, W, L, rank) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/ManagersHalf.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy parks (ID, parkalias, parkkey, parkname, city, state, country) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Parks.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy people (ID, playerID, birthYear, birthMonth, birthDay, birthCity, birthCountry, birthState, deathYear, deathMonth, deathDay, deathCountry, deathState, deathCity, nameFirst, nameLast, nameGiven, weight, height, bats, throws, debut, bbrefID, finalGame, retroID) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/People.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy pitching (playerID, yearID, stint, teamID, lgID, W, L, G, GS, CG, SHO, SV, IPouts, H, ER, HR, BB, SO, BAOpp, ERA, IBB, WP, HBP, BK, BFP, GF, R, SH, SF, GIDP) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Pitching.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy pitchingpost (playerID, yearID, round, teamID, lgID, W, L, G, GS, CG, SHO, SV, IPouts, H, ER, HR, BB, SO, BAOpp, ERA, IBB, WP, HBP, BK, BFP, GF, R, SH, SF, GIDP) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/PitchingPost.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy salaries (yearID, teamID, lgID, playerID, salary) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Salaries.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy schools (schoolID, name_full, city, state, country) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Schools.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy seriespost (yearID, round, teamIDwinner, lgIDwinner, teamIDloser, lgIDloser, wins, losses, ties) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/SeriesPost.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy teams (yearID, lgID, teamID, franchID, divID, Rank, G, Ghome, W, L, DivWin, WCWin, LgWin, WSWin, R, AB, H, "2B", "3B", HR, BB, SO, SB, CS, HBP, SF, RA, ER, ERA, CG, SHO, SV, IPouts, HA, HRA, BBA, SOA, E, DP, FP, name, park, attendance, BPF, PPF, teamIDBR, teamIDlahman45, teamIDretro) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/Teams.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy teamsfranchises (franchID, franchName, active, NAassoc) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/TeamsFranchises.csv' WITH (FORMAT CSV, HEADER TRUE);
\copy teamshalf (yearID, lgID, teamID, Half, divID, DivWin, Rank, G, W, L) FROM '/mnt/devdata/baseball_data/lahman_1871-2025_csv/clean/TeamsHalf.csv' WITH (FORMAT CSV, HEADER TRUE);

