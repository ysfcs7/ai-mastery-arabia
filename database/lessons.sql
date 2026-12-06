CREATE TABLE lessons (
    id UUID PRIMARY KEY,
    course_id UUID,
    title VARCHAR(255),
    content TEXT,
    lesson_order INTEGER
);
