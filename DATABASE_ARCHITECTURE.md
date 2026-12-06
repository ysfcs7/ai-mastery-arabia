# Database Architecture

## Core Tables

### Users

- id
- name
- email
- password_hash
- role
- created_at

### Profiles

- user_id
- bio
- country
- language
- avatar

### Courses

- id
- title
- description
- category
- level

### Lessons

- id
- course_id
- title
- content

### Quizzes

- id
- lesson_id
- title

### Certificates

- id
- user_id
- course_id

### AI Chats

- id
- user_id
- message
- response

### Jobs

- id
- company
- title

### Communities

- id
- name
- description
