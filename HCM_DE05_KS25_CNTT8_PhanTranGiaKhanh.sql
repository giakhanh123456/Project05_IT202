CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE Teams (
    team_id VARCHAR(255) PRIMARY KEY,
    team_name VARCHAR(255) NOT NULL,
    team_nation VARCHAR(255) NOT NULL,
    team_owner VARCHAR(255) NULL,
    team_foundedyear INT NOT NULL CHECK (team_foundedyear BETWEEN 1970 AND 2026)
);


CREATE TABLE Players (
    player_id VARCHAR(255) PRIMARY KEY,
    fullname VARCHAR(255) NOT NULL,
    nickname VARCHAR(255) NOT NULL,
    position VARCHAR(255) NOT NULL CHECK (position IN ('Top','Jungler','Mid','ADC','Support')),
    salary DECIMAL(15, 2) NOT NULL,
    team_id VARCHAR(255) NOT NULL,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

CREATE TABLE Matchs (
    match_id VARCHAR(255) PRIMARY KEY,
    starttime DATETIME NOT NULL,
    results VARCHAR(255) NOT NULL
);

CREATE TABLE Match_Statistics (
    match_id VARCHAR(255),
    player_id VARCHAR(255),
    kills INT DEFAULT 0,
    deaths INT DEFAULT 0,
    assists INT DEFAULT 0,
    PRIMARY KEY (match_id, player_id),
	FOREIGN KEY (match_id) REFERENCES Matchs(match_id),
	FOREIGN KEY (player_id) REFERENCES Players(player_id)
);


ALTER TABLE Matchs
ADD prize DECIMAL(15,2);

ALTER TABLE Teams
CHANGE team_nation team_area VARCHAR(255);

DROP TABLE Match_Statistics;
DROP TABLE Matchs;

INSERT INTO Teams VALUES
('T01', 'GAM Esports', 'Vietnam', 'NGUYEN A', 2015),
('T02', 'T1', 'Korea', 'SKT Owner', 2012),
('T03', 'G2', 'Europe', 'Carlos', 2014),
('T04', 'EDG','China', NULL, 2013),
('T05', 'TL', 'USA', 'Steve', 2010);

INSERT INTO Players VALUES
('P01', 'Nguyen Van A', 'Levi', 'Jungler', 100000000, 'T01'),
('P02', 'Tran Van B', 'Faker', 'Mid', 200000000, 'T02'),
('P03', 'Le Van C', 'Caps', 'Mid', 120000000, 'T03'),
('P04', 'Pham Van D', 'Viper', 'ADC', 90000000, 'T04'),
('P05', 'Hoang Van E', 'CoreJJ', 'Support', 80000000, 'T05');

INSERT INTO Matchs (match_id, starttime, results, prize) VALUES
('MS_001', '2025-01-01 10:00:00', '2-1', 50000000),
('MS_002', '2025-02-03 10:00:00', '2-0', 60000000),
('MS_003', '2025-03-05 10:00:00', '1-2', 70000000),
('MS_004', '2025-04-07 10:00:00', '2-1', 80000000),
('MS_007', '2025-05-09 10:00:00', '2-0', 90000000);

INSERT INTO Match_Statistics VALUES
('MS_001', 'P01', 5, 2, 7),
('MS_002', 'P02', 10, 0, 4),
('MS_003', 'P03', 8, 7, 3),
('MS_004', 'P04', 6, 4, 8),
('MS_007', 'P05', 1, 8, 12);

SET SQL_SAFE_UPDATES = 0;

UPDATE Players
SET salary = salary + (salary * 20 / 100)
WHERE position = 'Jungler';

DELETE FROM Teams
WHERE team_owner IS NULL;

SELECT *
FROM Players
WHERE salary BETWEEN 50000000 AND 150000000;

SELECT *
FROM Matchs
WHERE match_id = 'MS_007';

SELECT nickname, position
FROM Players
WHERE team_id IN (SELECT team_id FROM Teams WHERE team_area = 'Vietnam');