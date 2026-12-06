CREATE TABLE profiles (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    bio TEXT,
    country VARCHAR(100),
    language VARCHAR(50),
    avatar_url TEXT
);
