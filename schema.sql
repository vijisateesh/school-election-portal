-- Create candidates table
CREATE TABLE IF NOT EXISTS candidates1 (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    class VARCHAR(20) NOT NULL,
    position VARCHAR(100) NOT NULL,
    symbol_image TEXT NOT NULL
);

-- Create votes table
CREATE TABLE IF NOT EXISTS votes1 (
    id SERIAL PRIMARY KEY,
    candidate_id INTEGER REFERENCES candidates(id) ON DELETE CASCADE,
    position VARCHAR(100) NOT NULL,
    voted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
