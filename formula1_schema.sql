-- Formula 1 Database Schema
-- This script creates the database structure for Formula 1 data

DROP DATABASE IF EXISTS formula1;
CREATE DATABASE formula1;
USE formula1;

-- Table: circuits
-- Stores information about racing circuits
CREATE TABLE circuits (
    circuitId INT PRIMARY KEY,
    circuitRef VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    country VARCHAR(255),
    lat DECIMAL(10, 6),
    lng DECIMAL(10, 6),
    alt INT,
    url VARCHAR(255),
    UNIQUE KEY (circuitRef)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: constructors
-- Stores information about Formula 1 constructors (teams)
CREATE TABLE constructors (
    constructorId INT PRIMARY KEY,
    constructorRef VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    nationality VARCHAR(255),
    url VARCHAR(255),
    UNIQUE KEY (constructorRef)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: drivers
-- Stores information about Formula 1 drivers
CREATE TABLE drivers (
    driverId INT PRIMARY KEY,
    driverRef VARCHAR(255) NOT NULL,
    number INT,
    code VARCHAR(3),
    forename VARCHAR(255) NOT NULL,
    surname VARCHAR(255) NOT NULL,
    dob DATE,
    nationality VARCHAR(255),
    url VARCHAR(255),
    UNIQUE KEY (driverRef)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: seasons
-- Stores information about Formula 1 seasons
CREATE TABLE seasons (
    year INT PRIMARY KEY,
    url VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: status
-- Stores race finish status (e.g., Finished, Accident, Collision)
CREATE TABLE status (
    statusId INT PRIMARY KEY,
    status VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: races
-- Stores information about individual races
CREATE TABLE races (
    raceId INT PRIMARY KEY,
    year INT NOT NULL,
    round INT NOT NULL,
    circuitId INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    date DATE NOT NULL,
    time TIME,
    url VARCHAR(255),
    fp1_date DATE,
    fp1_time TIME,
    fp2_date DATE,
    fp2_time TIME,
    fp3_date DATE,
    fp3_time TIME,
    quali_date DATE,
    quali_time TIME,
    sprint_date DATE,
    sprint_time TIME,
    FOREIGN KEY (year) REFERENCES seasons(year) ON DELETE CASCADE,
    FOREIGN KEY (circuitId) REFERENCES circuits(circuitId) ON DELETE CASCADE,
    UNIQUE KEY (year, round)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: results
-- Stores race results for each driver
CREATE TABLE results (
    resultId INT PRIMARY KEY,
    raceId INT NOT NULL,
    driverId INT NOT NULL,
    constructorId INT NOT NULL,
    number INT,
    grid INT NOT NULL,
    position INT,
    positionText VARCHAR(255) NOT NULL,
    positionOrder INT NOT NULL,
    points DECIMAL(8, 2) NOT NULL,
    laps INT NOT NULL,
    time VARCHAR(255),
    milliseconds INT,
    fastestLap INT,
    `rank` INT,
    fastestLapTime VARCHAR(255),
    fastestLapSpeed DECIMAL(10, 3),
    statusId INT NOT NULL,
    FOREIGN KEY (raceId) REFERENCES races(raceId) ON DELETE CASCADE,
    FOREIGN KEY (driverId) REFERENCES drivers(driverId) ON DELETE CASCADE,
    FOREIGN KEY (constructorId) REFERENCES constructors(constructorId) ON DELETE CASCADE,
    FOREIGN KEY (statusId) REFERENCES status(statusId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: qualifying
-- Stores qualifying session results
CREATE TABLE qualifying (
    qualifyId INT PRIMARY KEY,
    raceId INT NOT NULL,
    driverId INT NOT NULL,
    constructorId INT NOT NULL,
    number INT NOT NULL,
    position INT NOT NULL,
    q1 VARCHAR(255),
    q2 VARCHAR(255),
    q3 VARCHAR(255),
    FOREIGN KEY (raceId) REFERENCES races(raceId) ON DELETE CASCADE,
    FOREIGN KEY (driverId) REFERENCES drivers(driverId) ON DELETE CASCADE,
    FOREIGN KEY (constructorId) REFERENCES constructors(constructorId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: sprint_results
-- Stores sprint race results
CREATE TABLE sprint_results (
    resultId INT PRIMARY KEY,
    raceId INT NOT NULL,
    driverId INT NOT NULL,
    constructorId INT NOT NULL,
    number INT NOT NULL,
    grid INT NOT NULL,
    position INT,
    positionText VARCHAR(255) NOT NULL,
    positionOrder INT NOT NULL,
    points DECIMAL(8, 2) NOT NULL,
    laps INT NOT NULL,
    time VARCHAR(255),
    milliseconds INT,
    fastestLap INT,
    fastestLapTime VARCHAR(255),
    statusId INT NOT NULL,
    FOREIGN KEY (raceId) REFERENCES races(raceId) ON DELETE CASCADE,
    FOREIGN KEY (driverId) REFERENCES drivers(driverId) ON DELETE CASCADE,
    FOREIGN KEY (constructorId) REFERENCES constructors(constructorId) ON DELETE CASCADE,
    FOREIGN KEY (statusId) REFERENCES status(statusId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: driver_standings
-- Stores driver championship standings after each race
CREATE TABLE driver_standings (
    driverStandingsId INT PRIMARY KEY,
    raceId INT NOT NULL,
    driverId INT NOT NULL,
    points DECIMAL(8, 2) NOT NULL,
    position INT NOT NULL,
    positionText VARCHAR(255) NOT NULL,
    wins INT NOT NULL,
    FOREIGN KEY (raceId) REFERENCES races(raceId) ON DELETE CASCADE,
    FOREIGN KEY (driverId) REFERENCES drivers(driverId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: constructor_standings
-- Stores constructor championship standings after each race
CREATE TABLE constructor_standings (
    constructorStandingsId INT PRIMARY KEY,
    raceId INT NOT NULL,
    constructorId INT NOT NULL,
    points DECIMAL(8, 2) NOT NULL,
    position INT NOT NULL,
    positionText VARCHAR(255) NOT NULL,
    wins INT NOT NULL,
    FOREIGN KEY (raceId) REFERENCES races(raceId) ON DELETE CASCADE,
    FOREIGN KEY (constructorId) REFERENCES constructors(constructorId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: constructor_results
-- Stores constructor results for each race
CREATE TABLE constructor_results (
    constructorResultsId INT PRIMARY KEY,
    raceId INT NOT NULL,
    constructorId INT NOT NULL,
    points DECIMAL(8, 2),
    status VARCHAR(255),
    FOREIGN KEY (raceId) REFERENCES races(raceId) ON DELETE CASCADE,
    FOREIGN KEY (constructorId) REFERENCES constructors(constructorId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: lap_times
-- Stores lap times for each driver in each race
CREATE TABLE lap_times (
    raceId INT NOT NULL,
    driverId INT NOT NULL,
    lap INT NOT NULL,
    position INT NOT NULL,
    time VARCHAR(255) NOT NULL,
    milliseconds INT NOT NULL,
    PRIMARY KEY (raceId, driverId, lap),
    FOREIGN KEY (raceId) REFERENCES races(raceId) ON DELETE CASCADE,
    FOREIGN KEY (driverId) REFERENCES drivers(driverId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: pit_stops
-- Stores pit stop information
CREATE TABLE pit_stops (
    raceId INT NOT NULL,
    driverId INT NOT NULL,
    stop INT NOT NULL,
    lap INT NOT NULL,
    time TIME NOT NULL,
    duration VARCHAR(255) NOT NULL,
    milliseconds INT NOT NULL,
    PRIMARY KEY (raceId, driverId, stop),
    FOREIGN KEY (raceId) REFERENCES races(raceId) ON DELETE CASCADE,
    FOREIGN KEY (driverId) REFERENCES drivers(driverId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create indexes for better query performance
CREATE INDEX idx_races_year ON races(year);
CREATE INDEX idx_races_circuit ON races(circuitId);
CREATE INDEX idx_results_race ON results(raceId);
CREATE INDEX idx_results_driver ON results(driverId);
CREATE INDEX idx_results_constructor ON results(constructorId);
CREATE INDEX idx_qualifying_race ON qualifying(raceId);
CREATE INDEX idx_qualifying_driver ON qualifying(driverId);
CREATE INDEX idx_driver_standings_race ON driver_standings(raceId);
CREATE INDEX idx_driver_standings_driver ON driver_standings(driverId);
CREATE INDEX idx_constructor_standings_race ON constructor_standings(raceId);
CREATE INDEX idx_constructor_standings_constructor ON constructor_standings(constructorId);
CREATE INDEX idx_lap_times_race_driver ON lap_times(raceId, driverId);
CREATE INDEX idx_pit_stops_race_driver ON pit_stops(raceId, driverId);
