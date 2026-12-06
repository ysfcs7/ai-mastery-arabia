CREATE TABLE certificates (
    id UUID PRIMARY KEY,
    user_id UUID,
    course_id UUID,
    issue_date TIMESTAMP
);
