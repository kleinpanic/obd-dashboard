-- OBD Commander database schema.
-- This mirrors the tables created by server.py's init_db(); the application
-- creates these at runtime, so this file is reference documentation only.

-- Per-vehicle gauge/profile settings, keyed by VIN.
CREATE TABLE IF NOT EXISTS vehicle_profiles (
    vin TEXT PRIMARY KEY,
    make TEXT,
    model TEXT,
    year INTEGER,
    max_rpm INTEGER DEFAULT 8000,
    max_speed INTEGER DEFAULT 200,
    redline_rpm INTEGER DEFAULT 6500,
    normal_temp_min REAL DEFAULT 70,
    normal_temp_max REAL DEFAULT 95,
    warning_temp REAL DEFAULT 105,
    low_fuel_warning REAL DEFAULT 25,
    low_fuel_danger REAL DEFAULT 15,
    created_at REAL,
    updated_at REAL
);

-- One row per driving session.
CREATE TABLE IF NOT EXISTS sessions (
    id TEXT PRIMARY KEY,
    vin TEXT,
    start_time REAL,
    end_time REAL,
    distance_km REAL DEFAULT 0,
    max_rpm INTEGER DEFAULT 0,
    max_speed INTEGER DEFAULT 0,
    avg_fuel REAL DEFAULT 0,
    FOREIGN KEY (vin) REFERENCES vehicle_profiles(vin)
);

-- Time-series sensor readings.
CREATE TABLE IF NOT EXISTS sensor_data (
    timestamp REAL,
    session_id TEXT,
    sensor TEXT,
    value REAL,
    unit TEXT,
    PRIMARY KEY (timestamp, sensor)
);
CREATE INDEX IF NOT EXISTS idx_sensor ON sensor_data(sensor);
CREATE INDEX IF NOT EXISTS idx_session ON sensor_data(session_id);
CREATE INDEX IF NOT EXISTS idx_timestamp ON sensor_data(timestamp);

-- Diagnostic trouble code history.
CREATE TABLE IF NOT EXISTS dtc_history (
    timestamp REAL PRIMARY KEY,
    code TEXT,
    description TEXT,
    cleared INTEGER DEFAULT 0
);

-- Aggregated lifetime stats per vehicle.
CREATE TABLE IF NOT EXISTS vehicle_stats (
    vin TEXT PRIMARY KEY,
    total_sessions INTEGER DEFAULT 0,
    total_distance_km REAL DEFAULT 0,
    total_duration_seconds INTEGER DEFAULT 0,
    max_rpm_ever INTEGER DEFAULT 0,
    max_speed_ever INTEGER DEFAULT 0,
    avg_rpm REAL DEFAULT 0,
    avg_speed REAL DEFAULT 0,
    last_session REAL
);
