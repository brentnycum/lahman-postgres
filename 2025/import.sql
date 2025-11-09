-- Auto-generated COPY commands
\set ON_ERROR_STOP on

COPY allstarfull (playerID, yearID, gameNum, gameID, teamID, lgID, GP, startingPos)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/AllstarFull.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY appearances (yearID, teamID, lgID, playerID, G_all, GS, G_batting, G_defense, G_p, G_c, G_1b, G_2b, G_3b, G_ss, G_lf, G_cf, G_rf, G_of, G_dh, G_ph, G_pr)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Appearances.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY awardsmanagers (playerID, awardID, yearID, lgID, tie, notes)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/AwardsManagers.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY awardsplayers (playerID, awardID, yearID, lgID, tie, notes)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/AwardsPlayers.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY awardssharemanagers (awardID, yearID, lgID, playerID, pointsWon, pointsMax, votesFirst)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/AwardsShareManagers.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY awardsshareplayers (awardID, yearID, lgID, playerID, pointsWon, pointsMax, votesFirst)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/AwardsSharePlayers.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY batting (playerID, yearID, stint, teamID, lgID, G, G_batting, AB, R, H, 2B, 3B, HR, RBI, SB, CS, BB, SO, IBB, HBP, SH, SF, GIDP, G_old)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Batting.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY battingpost (yearID, round, playerID, teamID, lgID, G, AB, R, H, 2B, 3B, HR, RBI, SB, CS, BB, SO, IBB, HBP, SH, SF, GIDP)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/BattingPost.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY collegeplaying (playerID, schoolID, yearID)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/CollegePlaying.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY fielding (playerID, yearID, stint, teamID, lgID, POS, G, GS, InnOuts, PO, A, E, DP, PB, WP, SB, CS, ZR)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Fielding.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY fieldingof (playerID, yearID, stint, Glf, Gcf, Grf)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/FieldingOF.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY fieldingofsplit (playerID, yearID, stint, teamID, lgID, POS, G, GS, InnOuts, PO, A, E, DP, PB, WP, SB, CS, ZR)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/FieldingOFsplit.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY fieldingpost (playerID, yearID, teamID, lgID, round, POS, G, GS, InnOuts, PO, A, E, DP, TP, PB, SB, CS)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/FieldingPost.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY halloffame (playerID, yearid, votedBy, ballots, needed, votes, inducted, category, needed_note)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/HallOfFame.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY homegames (yearkey, leaguekey, teamkey, parkkey, spanfirst, spanlast, games, openings, attendance)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/HomeGames.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY managers (playerID, yearID, teamID, lgID, inseason, G, W, L, rank, plyrMgr)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Managers.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY managershalf (playerID, yearID, teamID, lgID, inseason, half, G, W, L, rank)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/ManagersHalf.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY parks (ID, parkalias, parkkey, parkname, city, state, country)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Parks.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY people (ID, playerID, birthYear, birthMonth, birthDay, birthCity, birthCountry, birthState, deathYear, deathMonth, deathDay, deathCountry, deathState, deathCity, nameFirst, nameLast, nameGiven, weight, height, bats, throws, debut, bbrefID, finalGame, retroID)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/People.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY pitching (playerID, yearID, stint, teamID, lgID, W, L, G, GS, CG, SHO, SV, IPouts, H, ER, HR, BB, SO, BAOpp, ERA, IBB, WP, HBP, BK, BFP, GF, R, SH, SF, GIDP)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Pitching.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY pitchingpost (playerID, yearID, round, teamID, lgID, W, L, G, GS, CG, SHO, SV, IPouts, H, ER, HR, BB, SO, BAOpp, ERA, IBB, WP, HBP, BK, BFP, GF, R, SH, SF, GIDP)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/PitchingPost.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY salaries (yearID, teamID, lgID, playerID, salary)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Salaries.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY schools (schoolID, name_full, city, state, country)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Schools.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY seriespost (yearID, round, teamIDwinner, lgIDwinner, teamIDloser, lgIDloser, wins, losses, ties)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/SeriesPost.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY teams (yearID, lgID, teamID, franchID, divID, Rank, G, Ghome, W, L, DivWin, WCWin, LgWin, WSWin, R, AB, H, 2B, 3B, HR, BB, SO, SB, CS, HBP, SF, RA, ER, ERA, CG, SHO, SV, IPouts, HA, HRA, BBA, SOA, E, DP, FP, name, park, attendance, BPF, PPF, teamIDBR, teamIDlahman45, teamIDretro)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/Teams.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY teamsfranchises (franchID, franchName, active, NAassoc)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/TeamsFranchises.csv' WITH (FORMAT CSV, HEADER TRUE);

COPY teamshalf (yearID, lgID, teamID, Half, divID, DivWin, Rank, G, W, L)
FROM '/mnt/devdata/baseball_data/lahman_1871-2024u_csv/processed_csv/TeamsHalf.csv' WITH (FORMAT CSV, HEADER TRUE);

