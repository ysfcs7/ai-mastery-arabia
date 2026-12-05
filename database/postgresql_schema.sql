CREATE TABLE users (
 id UUID PRIMARY KEY,
 name VARCHAR(255),
 email VARCHAR(255) UNIQUE,
 password_hash TEXT,
 role VARCHAR(50),
 created_at TIMESTAMP
);

CREATE TABLE courses (
 id UUID PRIMARY KEY,
 title VARCHAR(255),
 description TEXT,
 level VARCHAR(50),
 created_at TIMESTAMP
);
