CREATE TABLE enrollments (
    id UUID PRIMARY KEY,
    user_id UUID,
    course_id UUID,
    enrolled_at TIMESTAMP
);
