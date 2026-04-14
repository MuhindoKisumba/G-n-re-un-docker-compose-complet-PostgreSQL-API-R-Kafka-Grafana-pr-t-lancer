CREATE TABLE IF NOT EXISTS cas_epidemio (
    id SERIAL PRIMARY KEY,
    date DATE,
    region TEXT,
    cas INT,
    deces INT,
    gueris INT
);
