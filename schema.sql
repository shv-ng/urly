CREATE TABLE IF NOT EXISTS urldb (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    original_url TEXT NOT NULL,
    short_url TEXT NOT NULL UNIQUE,
    deleted bool DEFAULT false,
    expired_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW()
);
