# Database Design

## Users

- id
- name
- email
- password
- role
- created_at

## Courses

- id
- title
- description
- category
- level
- instructor

## Lessons

- id
- course_id
- title
- content
- video_url

## Quizzes

- id
- course_id
- title

## Certificates

- id
- user_id
- course_id

## AI Agents

- id
- name
- description

## Jobs

- id
- company
- position
- salary
