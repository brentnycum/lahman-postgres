-- Auto-generated schema with surrogate keys
BEGIN;

DROP TABLE IF EXISTS allstarfull CASCADE;
CREATE TABLE allstarfull (
    allstarfull_id BIGSERIAL PRIMARY KEY,
playerID varchar(10) NOT NULL,
yearID int NOT NULL,
gameNum int,
gameID varchar(12),
teamID varchar(3),
lgID varchar(3),
GP int,
startingPos int
);

CREATE INDEX idx_allstarfull_playerID_yearID ON allstarfull (playerID, yearID);

DROP TABLE IF EXISTS appearances CASCADE;
CREATE TABLE appearances (
    appearances_id BIGSERIAL PRIMARY KEY,
yearID int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
playerID varchar(25) NOT NULL,
G_all int,
GS int,
G_batting int,
G_defense int,
G_p int,
G_c int,
G_1b int,
G_2b int,
G_3b int,
G_ss int,
G_lf int,
G_cf int,
G_rf int,
G_of int,
G_dh int,
G_ph int,
G_pr int
);

CREATE INDEX idx_appearances_playerID_yearID ON appearances (playerID, yearID);

DROP TABLE IF EXISTS awardsmanagers CASCADE;
CREATE TABLE awardsmanagers (
    awardsmanagers_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
awardID varchar(125) NOT NULL,
yearID int NOT NULL,
lgID varchar(3) NOT NULL,
tie varchar(1),
notes varchar(100)
);

CREATE INDEX idx_awardsmanagers_playerID_yearID ON awardsmanagers (playerID, yearID);

DROP TABLE IF EXISTS awardsplayers CASCADE;
CREATE TABLE awardsplayers (
    awardsplayers_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
awardID varchar(125) NOT NULL,
yearID int NOT NULL,
lgID varchar(3),
tie varchar(1),
notes varchar(100)
);

CREATE INDEX idx_awardsplayers_playerID_yearID ON awardsplayers (playerID, yearID);

DROP TABLE IF EXISTS awardssharemanagers CASCADE;
CREATE TABLE awardssharemanagers (
    awardssharemanagers_id BIGSERIAL PRIMARY KEY,
awardID varchar(125) NOT NULL,
yearID int NOT NULL,
lgID varchar(3),
playerID varchar(30) NOT NULL,
pointsWon int NOT NULL,
pointsMax int NOT NULL,
votesFirst int NOT NULL
);

CREATE INDEX idx_awardssharemanagers_awardID_yearID ON awardssharemanagers (awardID, yearID);

DROP TABLE IF EXISTS awardsshareplayers CASCADE;
CREATE TABLE awardsshareplayers (
    awardsshareplayers_id BIGSERIAL PRIMARY KEY,
awardID varchar(125) NOT NULL,
yearID int NOT NULL,
lgID varchar(3),
playerID varchar(30) NOT NULL,
pointsWon int NOT NULL,
pointsMax int NOT NULL,
votesFirst int
);

CREATE INDEX idx_awardsshareplayers_awardID_yearID ON awardsshareplayers (awardID, yearID);

DROP TABLE IF EXISTS batting CASCADE;
CREATE TABLE batting (
    batting_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
stint int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
G int,
AB int,
R int,
H int,
"2B" int,
"3B" int,
HR int,
RBI int,
SB int,
CS int,
BB int,
SO int,
IBB int,
HBP int,
SH int,
SF int,
GIDP int
);

CREATE INDEX idx_batting_playerID_yearID_stint ON batting (playerID, yearID, stint);

DROP TABLE IF EXISTS battingpost CASCADE;
CREATE TABLE battingpost (
    battingpost_id BIGSERIAL PRIMARY KEY,
yearID int NOT NULL,
round varchar(20) NOT NULL,
playerID varchar(30) NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
G int,
AB int,
R int,
H int,
"2B" int,
"3B" int,
HR int,
RBI int,
SB int,
CS int,
BB int,
SO int,
IBB int,
HBP int,
SH int,
SF int,
GIDP int
);

CREATE INDEX idx_battingpost_playerID_yearID_round ON battingpost (playerID, yearID, round);

DROP TABLE IF EXISTS collegeplaying CASCADE;
CREATE TABLE collegeplaying (
    collegeplaying_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
schoolID varchar(25) NOT NULL,
yearID int
);

CREATE INDEX idx_collegeplaying_playerID_yearID ON collegeplaying (playerID, yearID);

DROP TABLE IF EXISTS fielding CASCADE;
CREATE TABLE fielding (
    fielding_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
stint int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
POS varchar(2) NOT NULL,
G int,
GS int,
InnOuts int,
PO int,
A int,
E int,
DP int,
PB int,
WP int,
SB int,
CS int,
ZR int
);

CREATE INDEX idx_fielding_playerID_yearID_stint_POS ON fielding (playerID, yearID, stint, POS);

DROP TABLE IF EXISTS fieldingof CASCADE;
CREATE TABLE fieldingof (
    fieldingof_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
stint int NOT NULL,
Glf int,
Gcf int,
Grf int
);

CREATE INDEX idx_fieldingof_playerID_yearID_stint ON fieldingof (playerID, yearID, stint);

DROP TABLE IF EXISTS fieldingofsplit CASCADE;
CREATE TABLE fieldingofsplit (
    fieldingofsplit_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
stint int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
POS varchar(2) NOT NULL,
G int,
GS int,
InnOuts int,
PO int,
A int,
E int,
DP int,
PB int,
WP int,
SB int,
CS int,
ZR int
);

CREATE INDEX idx_fieldingofsplit_playerID_yearID_stint_POS ON fieldingofsplit (playerID, yearID, stint, POS);

DROP TABLE IF EXISTS fieldingpost CASCADE;
CREATE TABLE fieldingpost (
    fieldingpost_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
round varchar(20) NOT NULL,
POS varchar(2) NOT NULL,
G int,
GS int,
InnOuts int,
PO int,
A int,
E int,
DP int,
TP int,
PB int,
SB int,
CS int
);

CREATE INDEX idx_fieldingpost_playerID_yearID_round_POS ON fieldingpost (playerID, yearID, round, POS);

DROP TABLE IF EXISTS halloffame CASCADE;
CREATE TABLE halloffame (
    halloffame_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
votedBy varchar(60) NOT NULL,
ballots int,
needed int,
votes int,
inducted varchar(1),
category varchar(20),
needed_note varchar(130)
);

CREATE INDEX idx_halloffame_playerID_yearID ON halloffame (playerID, yearID);

DROP TABLE IF EXISTS homegames CASCADE;
CREATE TABLE homegames (
    homegames_id BIGSERIAL PRIMARY KEY,
yearkey int NOT NULL,
leaguekey varchar(3) NOT NULL,
teamkey varchar(3) NOT NULL,
parkkey varchar(30) NOT NULL,
spanfirst date NOT NULL,
spanlast date NOT NULL,
games int NOT NULL,
openings int NOT NULL,
attendance int NOT NULL
);

CREATE INDEX idx_homegames_yearkey_leaguekey_teamkey_parkkey ON homegames (yearkey, leaguekey, teamkey, parkkey);

DROP TABLE IF EXISTS managers CASCADE;
CREATE TABLE managers (
    managers_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
inseason int NOT NULL,
G int,
W int,
L int,
rank int,
plyrMgr varchar(1)
);

CREATE INDEX idx_managers_playerID_yearID_inseason ON managers (playerID, yearID, inseason);

DROP TABLE IF EXISTS managershalf CASCADE;
CREATE TABLE managershalf (
    managershalf_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
inseason int,
half int NOT NULL,
G int,
W int,
L int,
rank int
);

CREATE INDEX idx_managershalf_playerID_yearID_half ON managershalf (playerID, yearID, half);

DROP TABLE IF EXISTS parks CASCADE;
CREATE TABLE parks (
    parks_id BIGSERIAL PRIMARY KEY,
ID int NOT NULL,
parkalias varchar(255),
parkkey varchar(30) NOT NULL,
parkname varchar(255) NOT NULL,
city varchar(100) NOT NULL,
state varchar(100),
country varchar(100) NOT NULL
);

CREATE INDEX idx_parks_parkkey ON parks (parkkey);

DROP TABLE IF EXISTS people CASCADE;
CREATE TABLE people (
    people_id BIGSERIAL PRIMARY KEY,
ID int NOT NULL,
playerID varchar(30) NOT NULL,
birthYear int,
birthMonth int,
birthDay int,
birthCity varchar(50),
birthCountry varchar(50),
birthState varchar(50),
deathYear int,
deathMonth int,
deathDay int,
deathCountry varchar(50),
deathState varchar(50),
deathCity varchar(50),
nameFirst varchar(100),
nameLast varchar(100),
nameGiven varchar(255),
weight int,
height int,
bats varchar(1),
throws varchar(1),
debut date,
bbrefID varchar(10),
finalGame date,
retroID varchar(10)
);

CREATE INDEX idx_people_playerID ON people (playerID);

DROP TABLE IF EXISTS pitching CASCADE;
CREATE TABLE pitching (
    pitching_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
stint int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
W int,
L int,
G int,
GS int,
CG int,
SHO int,
SV int,
IPouts int,
H int,
ER int,
HR int,
BB int,
SO int,
BAOpp real,
ERA real,
IBB int,
WP int,
HBP int,
BK int,
BFP int,
GF int,
R int,
SH int,
SF int,
GIDP int
);

CREATE INDEX idx_pitching_playerID_yearID_stint ON pitching (playerID, yearID, stint);

DROP TABLE IF EXISTS pitchingpost CASCADE;
CREATE TABLE pitchingpost (
    pitchingpost_id BIGSERIAL PRIMARY KEY,
playerID varchar(30) NOT NULL,
yearID int NOT NULL,
round varchar(20) NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3),
W int,
L int,
G int,
GS int,
CG int,
SHO int,
SV int,
IPouts int,
H int,
ER int,
HR int,
BB int,
SO int,
BAOpp real,
ERA real,
IBB int,
WP int,
HBP int,
BK int,
BFP int,
GF int,
R int,
SH int,
SF int,
GIDP int
);

CREATE INDEX idx_pitchingpost_playerID_yearID_round ON pitchingpost (playerID, yearID, round);

DROP TABLE IF EXISTS salaries CASCADE;
CREATE TABLE salaries (
    salaries_id BIGSERIAL PRIMARY KEY,
yearID int NOT NULL,
teamID varchar(3) NOT NULL,
lgID varchar(3) NOT NULL,
playerID varchar(30) NOT NULL,
salary bigint NOT NULL
);

CREATE INDEX idx_salaries_yearID_teamID_playerID ON salaries (yearID, teamID, playerID);

DROP TABLE IF EXISTS schools CASCADE;
CREATE TABLE schools (
    schools_id BIGSERIAL PRIMARY KEY,
schoolID varchar(25) NOT NULL,
name_full varchar(255) NOT NULL,
city varchar(100) NOT NULL,
state varchar(100),
country varchar(100) NOT NULL
);

CREATE INDEX idx_schools_schoolID ON schools (schoolID);

DROP TABLE IF EXISTS seriespost CASCADE;
CREATE TABLE seriespost (
    seriespost_id BIGSERIAL PRIMARY KEY,
yearID int NOT NULL,
round varchar(50) NOT NULL,
teamIDwinner varchar(3) NOT NULL,
lgIDwinner varchar(3),
teamIDloser varchar(3) NOT NULL,
lgIDloser varchar(3),
wins int,
losses int,
ties int
);

CREATE INDEX idx_seriespost_yearID_round ON seriespost (yearID, round);

DROP TABLE IF EXISTS teams CASCADE;
CREATE TABLE teams (
    teams_id BIGSERIAL PRIMARY KEY,
yearID int NOT NULL,
lgID varchar(3) NOT NULL,
teamID varchar(3) NOT NULL,
franchID varchar(3),
divID varchar(1),
Rank int,
G int,
Ghome int,
W int,
L int,
DivWin varchar(1),
WCWin varchar(1),
LgWin varchar(1),
WSWin varchar(1),
R int,
AB int,
H int,
"2B" int,
"3B" int,
HR int,
BB int,
SO int,
SB int,
CS int,
HBP int,
SF int,
RA int,
ER int,
ERA real,
CG int,
SHO int,
SV int,
IPouts int,
HA int,
HRA int,
BBA int,
SOA int,
E int,
DP int,
FP real,
name varchar(100),
park varchar(255),
attendance bigint,
BPF int,
PPF int,
teamIDBR varchar(3),
teamIDlahman45 varchar(3),
teamIDretro varchar(3)
);

CREATE INDEX idx_teams_yearID_lgID_teamID ON teams (yearID, lgID, teamID);

DROP TABLE IF EXISTS teamsfranchises CASCADE;
CREATE TABLE teamsfranchises (
    teamsfranchises_id BIGSERIAL PRIMARY KEY,
franchID varchar(3) NOT NULL,
franchName varchar(50) NOT NULL,
active varchar(3),
NAassoc varchar(3)
);

CREATE INDEX idx_teamsfranchises_franchID ON teamsfranchises (franchID);

DROP TABLE IF EXISTS teamshalf CASCADE;
CREATE TABLE teamshalf (
    teamshalf_id BIGSERIAL PRIMARY KEY,
yearID int NOT NULL,
lgID varchar(3) NOT NULL,
teamID varchar(3) NOT NULL,
Half int NOT NULL,
divID varchar(1),
DivWin varchar(1),
Rank int,
G int,
W int,
L int
);

CREATE INDEX idx_teamshalf_yearID_lgID_teamID_Half ON teamshalf (yearID, lgID, teamID, Half);

COMMIT;
