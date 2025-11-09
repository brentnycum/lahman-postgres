-- Modified by: Brent Nycum
-- Updated with surrogate keys by: Grok (xAI)
BEGIN TRANSACTION;

-- --------------------------------------------------------
-- Table: AllstarFull
-- --------------------------------------------------------
DROP TABLE IF EXISTS AllstarFull CASCADE;
CREATE TABLE allstarfull (
    allstarfull_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    gameNum int DEFAULT NULL,
    gameID varchar(12) DEFAULT NULL,
    teamID varchar(3) DEFAULT NULL,
    lgID varchar(3) DEFAULT NULL,
    GP int DEFAULT NULL,
    startingPos int DEFAULT NULL
    -- REMOVE: , UNIQUE(playerID, yearID, gameNum, gameID)
);
-- --------------------------------------------------------
-- Table: Appearances
-- --------------------------------------------------------
DROP TABLE IF EXISTS Appearances CASCADE;
CREATE TABLE Appearances (
    appearances_id BIGSERIAL PRIMARY KEY,
    yearID int NOT NULL,
    teamID varchar(3) NOT NULL,
    lgID varchar(2) DEFAULT NULL,
    playerID varchar(10) NOT NULL,
    G_all int DEFAULT NULL,
    GS int DEFAULT NULL,
    G_batting int DEFAULT NULL,
    G_defense int DEFAULT NULL,
    G_p int DEFAULT NULL,
    G_c int DEFAULT NULL,
    G_1b int DEFAULT NULL,
    G_2b int DEFAULT NULL,
    G_3b int DEFAULT NULL,
    G_ss int DEFAULT NULL,
    G_lf int DEFAULT NULL,
    G_cf int DEFAULT NULL,
    G_rf int DEFAULT NULL,
    G_of int DEFAULT NULL,
    G_dh int DEFAULT NULL,
    G_ph int DEFAULT NULL,
    G_pr int DEFAULT NULL,
    UNIQUE(yearID, teamID, playerID)
);

-- --------------------------------------------------------
-- Table: AwardsManagers
-- --------------------------------------------------------
DROP TABLE IF EXISTS AwardsManagers CASCADE;
CREATE TABLE AwardsManagers (
    awardsmanagers_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    awardID varchar(25) NOT NULL,
    yearID int NOT NULL,
    lgID varchar(2) NOT NULL,
    tie varchar(1) DEFAULT NULL,
    notes varchar(100) DEFAULT NULL,
    UNIQUE(yearID, awardID, lgID, playerID)
);

-- --------------------------------------------------------
-- Table: AwardsPlayers
-- --------------------------------------------------------
DROP TABLE IF EXISTS AwardsPlayers CASCADE;
CREATE TABLE AwardsPlayers (
    awardsplayers_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    awardID varchar(255) NOT NULL,
    yearID int NOT NULL,
    lgID varchar(2) NOT NULL,
    tie varchar(1) DEFAULT NULL,
    notes varchar(100) DEFAULT NULL,
    UNIQUE(yearID, awardID, lgID, playerID)
);

-- --------------------------------------------------------
-- Table: AwardsShareManagers
-- --------------------------------------------------------
DROP TABLE IF EXISTS AwardsShareManagers CASCADE;
CREATE TABLE AwardsShareManagers (
    awardssharemanagers_id BIGSERIAL PRIMARY KEY,
    awardID varchar(25) NOT NULL,
    yearID int NOT NULL,
    lgID varchar(2) NOT NULL,
    playerID varchar(10) NOT NULL,
    pointsWon int DEFAULT NULL,
    pointsMax int DEFAULT NULL,
    votesFirst int DEFAULT NULL,
    UNIQUE(awardID, yearID, lgID, playerID)
);

-- --------------------------------------------------------
-- Table: AwardsSharePlayers
-- --------------------------------------------------------
DROP TABLE IF EXISTS AwardsSharePlayers CASCADE;
CREATE TABLE AwardsSharePlayers (
    awardsshareplayers_id BIGSERIAL PRIMARY KEY,
    awardID varchar(25) NOT NULL,
    yearID int NOT NULL,
    lgID varchar(2) NOT NULL,
    playerID varchar(10) NOT NULL,
    pointsWon double precision DEFAULT NULL,
    pointsMax int DEFAULT NULL,
    votesFirst double precision DEFAULT NULL,
    UNIQUE(awardID, yearID, lgID, playerID)
);

-- --------------------------------------------------------
-- Table: Batting
-- --------------------------------------------------------
DROP TABLE IF EXISTS Batting CASCADE;
CREATE TABLE Batting (
    batting_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    stint int NOT NULL,
    teamID varchar(3) DEFAULT NULL,
    lgID varchar(2) DEFAULT NULL,
    G int DEFAULT NULL,
    AB int DEFAULT NULL,
    R int DEFAULT NULL,
    H int DEFAULT NULL,
    H2B int DEFAULT NULL,
    H3B int DEFAULT NULL,
    HR int DEFAULT NULL,
    RBI int DEFAULT NULL,
    SB int DEFAULT NULL,
    CS int DEFAULT NULL,
    BB int DEFAULT NULL,
    SO int DEFAULT NULL,
    IBB int DEFAULT NULL,
    HBP int DEFAULT NULL,
    SH int DEFAULT NULL,
    SF int DEFAULT NULL,
    GIDP int DEFAULT NULL,
    UNIQUE(playerID, yearID, stint)
);

-- --------------------------------------------------------
-- Table: BattingPost
-- --------------------------------------------------------
DROP TABLE IF EXISTS BattingPost CASCADE;
CREATE TABLE BattingPost (
    battingpost_id BIGSERIAL PRIMARY KEY,
    yearID int NOT NULL,
    round varchar(10) NOT NULL,
    playerID varchar(10) NOT NULL,
    teamID varchar(3) DEFAULT NULL,
    lgID varchar(2) DEFAULT NULL,
    G int DEFAULT NULL,
    AB int DEFAULT NULL,
    R int DEFAULT NULL,
    H int DEFAULT NULL,
    H2B int DEFAULT NULL,
    H3B int DEFAULT NULL,
    HR int DEFAULT NULL,
    RBI int DEFAULT NULL,
    SB int DEFAULT NULL,
    CS int DEFAULT NULL,
    BB int DEFAULT NULL,
    SO int DEFAULT NULL,
    IBB int DEFAULT NULL,
    HBP int DEFAULT NULL,
    SH int DEFAULT NULL,
    SF int DEFAULT NULL,
    GIDP int DEFAULT NULL,
    UNIQUE(yearID, round, playerID)
);

-- --------------------------------------------------------
-- Table: CollegePlaying
-- --------------------------------------------------------
DROP TABLE IF EXISTS CollegePlaying CASCADE;
CREATE TABLE CollegePlaying (
    collegeplaying_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    schoolID varchar(15) NOT NULL,
    yearID int NOT NULL,
    UNIQUE(playerID, schoolID, yearID)
);

-- --------------------------------------------------------
-- Table: Fielding
-- --------------------------------------------------------
DROP TABLE IF EXISTS Fielding CASCADE;
CREATE TABLE Fielding (
    fielding_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    stint int NOT NULL,
    teamID varchar(3) DEFAULT NULL,
    lgID varchar(2) DEFAULT NULL,
    POS varchar(2) NOT NULL,
    G int DEFAULT NULL,
    GS int DEFAULT NULL,
    InnOuts int DEFAULT NULL,
    PO int DEFAULT NULL,
    A int DEFAULT NULL,
    E int DEFAULT NULL,
    DP int DEFAULT NULL,
    PB int DEFAULT NULL,
    WP int DEFAULT NULL,
    SB int DEFAULT NULL,
    CS int DEFAULT NULL,
    ZR double precision DEFAULT NULL,
    UNIQUE(playerID, yearID, stint, POS)
);

-- --------------------------------------------------------
-- Table: FieldingOF
-- --------------------------------------------------------
DROP TABLE IF EXISTS FieldingOF CASCADE;
CREATE TABLE FieldingOF (
    fieldingof_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    stint int NOT NULL,
    Glf int DEFAULT NULL,
    Gcf int DEFAULT NULL,
    Grf int DEFAULT NULL,
    UNIQUE(playerID, yearID, stint)
);

-- --------------------------------------------------------
-- Table: FieldingOFsplit
-- --------------------------------------------------------
DROP TABLE IF EXISTS FieldingOFsplit CASCADE;
CREATE TABLE FieldingOFsplit (
    fieldingofsplit_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    stint int NOT NULL,
    teamID varchar(3) DEFAULT NULL,
    lgID varchar(2) DEFAULT NULL,
    POS varchar(2) NOT NULL,
    G int DEFAULT NULL,
    GS int DEFAULT NULL,
    InnOuts int DEFAULT NULL,
    PO int DEFAULT NULL,
    A int DEFAULT NULL,
    E int DEFAULT NULL,
    DP int DEFAULT NULL,
    PB int DEFAULT NULL,
    WP int DEFAULT NULL,
    SB int DEFAULT NULL,
    CS int DEFAULT NULL,
    ZR double precision DEFAULT NULL,
    UNIQUE(playerID, yearID, stint, POS)
);

-- --------------------------------------------------------
-- Table: FieldingPost
-- --------------------------------------------------------
DROP TABLE IF EXISTS FieldingPost CASCADE;
CREATE TABLE FieldingPost (
    fieldingpost_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    teamID varchar(3) DEFAULT NULL,
    lgID varchar(2) DEFAULT NULL,
    round varchar(10) NOT NULL,
    POS varchar(2) NOT NULL,
    G int DEFAULT NULL,
    GS int DEFAULT NULL,
    InnOuts int DEFAULT NULL,
    PO int DEFAULT NULL,
    A int DEFAULT NULL,
    E int DEFAULT NULL,
    DP int DEFAULT NULL,
    TP int DEFAULT NULL,
    PB int DEFAULT NULL,
    SB int DEFAULT NULL,
    CS int DEFAULT NULL,
    UNIQUE(playerID, yearID, round, POS)
);

-- --------------------------------------------------------
-- Table: HallOfFame
-- --------------------------------------------------------
DROP TABLE IF EXISTS HallOfFame CASCADE;
CREATE TABLE HallOfFame (
    halloffame_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearid int NOT NULL,
    votedBy varchar(64) NOT NULL DEFAULT '',
    ballots int DEFAULT NULL,
    needed int DEFAULT NULL,
    votes int DEFAULT NULL,
    inducted varchar(1) DEFAULT NULL,
    category varchar(20) DEFAULT NULL,
    needed_note varchar(20) DEFAULT NULL,
    UNIQUE(playerID, yearid, votedBy)
);

-- --------------------------------------------------------
-- Table: HomeGames
-- --------------------------------------------------------
DROP TABLE IF EXISTS HomeGames CASCADE;
CREATE TABLE HomeGames (
    homegames_id BIGSERIAL PRIMARY KEY,
    year int NOT NULL,
    league varchar(64) DEFAULT NULL,
    team varchar(10) DEFAULT NULL,
    park varchar(10) DEFAULT NULL,
    span_first date DEFAULT NULL,
    span_last date DEFAULT NULL,
    games int DEFAULT NULL,
    openings int DEFAULT NULL,
    attendance int DEFAULT NULL,
    UNIQUE(year, league, team, park)
);

-- --------------------------------------------------------
-- Table: Managers
-- --------------------------------------------------------
DROP TABLE IF EXISTS Managers CASCADE;
CREATE TABLE Managers (
    managers_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) DEFAULT NULL,
    yearID int NOT NULL,
    teamID varchar(3) NOT NULL,
    lgID varchar(2) DEFAULT NULL,
    inseason int NOT NULL,
    G int DEFAULT NULL,
    W int DEFAULT NULL,
    L int DEFAULT NULL,
    rank int DEFAULT NULL,
    plyrMgr varchar(1) DEFAULT NULL,
    UNIQUE(yearID, teamID, inseason)
);

-- --------------------------------------------------------
-- Table: ManagersHalf
-- --------------------------------------------------------
DROP TABLE IF EXISTS ManagersHalf CASCADE;
CREATE TABLE ManagersHalf (
    managershalf_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    teamID varchar(3) NOT NULL,
    lgID varchar(2) DEFAULT NULL,
    inseason int DEFAULT NULL,
    half int NOT NULL,
    G int DEFAULT NULL,
    W int DEFAULT NULL,
    L int DEFAULT NULL,
    rank int DEFAULT NULL,
    UNIQUE(yearID, teamID, playerID, half)
);

-- --------------------------------------------------------
-- Table: Parks
-- --------------------------------------------------------
DROP TABLE IF EXISTS Parks CASCADE;
CREATE TABLE Parks (
    parks_id BIGSERIAL PRIMARY KEY,
    park varchar(50) NOT NULL,
    park_name varchar(100) DEFAULT NULL,
    park_alias varchar(100) DEFAULT NULL,
    city varchar(50) DEFAULT NULL,
    state varchar(50) DEFAULT NULL,
    country varchar(50) DEFAULT NULL,
    UNIQUE(park)
);

-- --------------------------------------------------------
-- Table: People
-- --------------------------------------------------------
DROP TABLE IF EXISTS People CASCADE;
CREATE TABLE People (
    people_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    birthYear int DEFAULT NULL,
    birthMonth int DEFAULT NULL,
    birthDay int DEFAULT NULL,
    birthCountry varchar(50) DEFAULT NULL,
    birthState varchar(50) DEFAULT NULL,
    birthCity varchar(50) DEFAULT NULL,
    deathYear int DEFAULT NULL,
    deathMonth int DEFAULT NULL,
    deathDay int DEFAULT NULL,
    deathCountry varchar(50) DEFAULT NULL,
    deathState varchar(50) DEFAULT NULL,
    deathCity varchar(50) DEFAULT NULL,
    nameFirst varchar(50) DEFAULT NULL,
    nameLast varchar(50) DEFAULT NULL,
    nameGiven varchar(255) DEFAULT NULL,
    weight int DEFAULT NULL,
    height double precision DEFAULT NULL,
    bats varchar(1) DEFAULT NULL,
    throws varchar(1) DEFAULT NULL,
    debut varchar(10) DEFAULT NULL,
    finalGame varchar(10) DEFAULT NULL,
    retroID varchar(9) DEFAULT NULL,
    bbrefID varchar(9) DEFAULT NULL,
    UNIQUE(playerID)
);

-- --------------------------------------------------------
-- Table: Pitching
-- --------------------------------------------------------
DROP TABLE IF EXISTS Pitching CASCADE;
CREATE TABLE Pitching (
    pitching_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    stint int NOT NULL,
    teamID varchar(3) DEFAULT NULL,
    lgID varchar(2) DEFAULT NULL,
    W int DEFAULT NULL,
    L int DEFAULT NULL,
    G int DEFAULT NULL,
    GS int DEFAULT NULL,
    CG int DEFAULT NULL,
    SHO int DEFAULT NULL,
    SV int DEFAULT NULL,
    IPouts int DEFAULT NULL,
    H int DEFAULT NULL,
    ER int DEFAULT NULL,
    HR int DEFAULT NULL,
    BB int DEFAULT NULL,
    SO int DEFAULT NULL,
    BAOpp double precision DEFAULT NULL,
    ERA double precision DEFAULT NULL,
    IBB int DEFAULT NULL,
    WP int DEFAULT NULL,
    HBP int DEFAULT NULL,
    BK int DEFAULT NULL,
    BFP int DEFAULT NULL,
    GF int DEFAULT NULL,
    R int DEFAULT NULL,
    SH int DEFAULT NULL,
    SF int DEFAULT NULL,
    GIDP int DEFAULT NULL,
    UNIQUE(playerID, yearID, stint)
);

-- --------------------------------------------------------
-- Table: PitchingPost
-- --------------------------------------------------------
DROP TABLE IF EXISTS PitchingPost CASCADE;
CREATE TABLE PitchingPost (
    pitchingpost_id BIGSERIAL PRIMARY KEY,
    playerID varchar(10) NOT NULL,
    yearID int NOT NULL,
    round varchar(10) NOT NULL,
    teamID varchar(3) DEFAULT NULL,
    lgID varchar(2) DEFAULT NULL,
    W int DEFAULT NULL,
    L int DEFAULT NULL,
    G int DEFAULT NULL,
    GS int DEFAULT NULL,
    CG int DEFAULT NULL,
    SHO int DEFAULT NULL,
    SV int DEFAULT NULL,
    IPouts int DEFAULT NULL,
    H int DEFAULT NULL,
    ER int DEFAULT NULL,
    HR int DEFAULT NULL,
    BB int DEFAULT NULL,
    SO int DEFAULT NULL,
    BAOpp double precision DEFAULT NULL,
    ERA double precision DEFAULT NULL,
    IBB int DEFAULT NULL,
    WP int DEFAULT NULL,
    HBP int DEFAULT NULL,
    BK int DEFAULT NULL,
    BFP int DEFAULT NULL,
    GF int DEFAULT NULL,
    R int DEFAULT NULL,
    SH int DEFAULT NULL,
    SF int DEFAULT NULL,
    GIDP int DEFAULT NULL,
    UNIQUE(playerID, yearID, round)
);

-- --------------------------------------------------------
-- Table: Salaries
-- --------------------------------------------------------
DROP TABLE IF EXISTS Salaries CASCADE;
CREATE TABLE Salaries (
    salaries_id BIGSERIAL PRIMARY KEY,
    yearID int NOT NULL,
    teamID varchar(3) NOT NULL,
    lgID varchar(2) NOT NULL,
    playerID varchar(10) NOT NULL,
    salary double precision DEFAULT NULL,
    UNIQUE(yearID, teamID, lgID, playerID)
);

-- --------------------------------------------------------
-- Table: Schools
-- --------------------------------------------------------
DROP TABLE IF EXISTS Schools CASCADE;
CREATE TABLE Schools (
    schools_id BIGSERIAL PRIMARY KEY,
    schoolID varchar(15) NOT NULL,
    schoolName varchar(255) DEFAULT NULL,
    schoolCity varchar(55) DEFAULT NULL,
    schoolState varchar(55) DEFAULT NULL,
    schoolNick varchar(55) DEFAULT NULL,
    UNIQUE(schoolID)
);

-- --------------------------------------------------------
-- Table: SeriesPost
-- --------------------------------------------------------
DROP TABLE IF EXISTS SeriesPost CASCADE;
CREATE TABLE SeriesPost (
    seriespost_id BIGSERIAL PRIMARY KEY,
    yearID int NOT NULL,
    round varchar(5) NOT NULL,
    teamIDwinner varchar(3) DEFAULT NULL,
    lgIDwinner varchar(2) DEFAULT NULL,
    teamIDloser varchar(3) DEFAULT NULL,
    lgIDloser varchar(2) DEFAULT NULL,
    wins int DEFAULT NULL,
    losses int DEFAULT NULL,
    ties int DEFAULT NULL,
    UNIQUE(yearID, round)
);

-- --------------------------------------------------------
-- Table: Teams
-- --------------------------------------------------------
DROP TABLE IF EXISTS Teams CASCADE;
CREATE TABLE Teams (
    teams_id BIGSERIAL PRIMARY KEY,
    yearID int NOT NULL,
    lgID varchar(2) NOT NULL,
    teamID varchar(3) NOT NULL,
    franchID varchar(3) DEFAULT NULL,
    divID varchar(1) DEFAULT NULL,
    Rank int DEFAULT NULL,
    G int DEFAULT NULL,
    Ghome int DEFAULT NULL,
    W int DEFAULT NULL,
    L int DEFAULT NULL,
    DivWin varchar(1) DEFAULT NULL,
    WCWin varchar(1) DEFAULT NULL,
    LgWin varchar(1) DEFAULT NULL,
    WSWin varchar(1) DEFAULT NULL,
    R int DEFAULT NULL,
    AB int DEFAULT NULL,
    H int DEFAULT NULL,
    H2B int DEFAULT NULL,
    H3B int DEFAULT NULL,
    HR int DEFAULT NULL,
    BB int DEFAULT NULL,
    SO int DEFAULT NULL,
    SB int DEFAULT NULL,
    CS int DEFAULT NULL,
    HBP int DEFAULT NULL,
    SF int DEFAULT NULL,
    RA int DEFAULT NULL,
    ER int DEFAULT NULL,
    ERA double precision DEFAULT NULL,
    CG int DEFAULT NULL,
    SHO int DEFAULT NULL,
    SV int DEFAULT NULL,
    IPouts int DEFAULT NULL,
    HA int DEFAULT NULL,
    HRA int DEFAULT NULL,
    BBA int DEFAULT NULL,
    SOA int DEFAULT NULL,
    E int DEFAULT NULL,
    DP int DEFAULT NULL,
    FP double precision DEFAULT NULL,
    name varchar(50) DEFAULT NULL,
    park varchar(255) DEFAULT NULL,
    attendance int DEFAULT NULL,
    BPF int DEFAULT NULL,
    PPF int DEFAULT NULL,
    teamIDBR varchar(3) DEFAULT NULL,
    teamIDlahman45 varchar(3) DEFAULT NULL,
    teamIDretro varchar(3) DEFAULT NULL,
    UNIQUE(yearID, lgID, teamID)
);

-- --------------------------------------------------------
-- Table: TeamsFranchises
-- --------------------------------------------------------
DROP TABLE IF EXISTS TeamsFranchises CASCADE;
CREATE TABLE TeamsFranchises (
    teamsfranchises_id BIGSERIAL PRIMARY KEY,
    franchID varchar(3) NOT NULL,
    franchName varchar(50) DEFAULT NULL,
    active varchar(2) DEFAULT NULL,
    NAassoc varchar(3) DEFAULT NULL,
    UNIQUE(franchID)
);

-- --------------------------------------------------------
-- Table: TeamsHalf
-- --------------------------------------------------------
DROP TABLE IF EXISTS TeamsHalf CASCADE;
CREATE TABLE TeamsHalf (
    teamshalf_id BIGSERIAL PRIMARY KEY,
    yearID int NOT NULL,
    lgID varchar(2) NOT NULL,
    teamID varchar(3) NOT NULL,
    Half varchar(1) NOT NULL,
    divID varchar(1) DEFAULT NULL,
    DivWin varchar(1) DEFAULT NULL,
    Rank int DEFAULT NULL,
    G int DEFAULT NULL,
    W int DEFAULT NULL,
    L int DEFAULT NULL,
    UNIQUE(yearID, teamID, lgID, Half)
);

END TRANSACTION;
