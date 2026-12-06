CREATE TABLE courses (
    id UUID PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    category VARCHAR(100),
    level VARCHAR(50),
    instructor_id UUID,
    created_at TIMESTAMP
);
