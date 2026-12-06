-- Create tables for the synthetic deployment case study.

CREATE TABLE IF NOT EXISTS deployments (
    deployment_id INTEGER PRIMARY KEY,
    deployment_date DATE NOT NULL,
    region TEXT NOT NULL,
    sales_team TEXT NOT NULL,
    activation_status TEXT NOT NULL
        CHECK (activation_status IN ('Activated', 'Pending'))
);

CREATE TABLE IF NOT EXISTS monthly_targets (
    target_month DATE NOT NULL,
    region TEXT NOT NULL,
    sales_team TEXT NOT NULL,
    monthly_target INTEGER NOT NULL CHECK (monthly_target >= 0),
    PRIMARY KEY (target_month, region, sales_team)
);

-- Import the two CSV files into their matching tables using your
-- PostgreSQL client (for example, pgAdmin's Import/Export Data tool).
