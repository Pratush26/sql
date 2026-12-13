CREATE TABLE IF NOT EXISTS user (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(), -- primary key ensures - unique & not null
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT NOT NULL,
    age INT NOT NULL CHECK (age >= 3 AND age <= 70),
    courseID UUID FOREIGN KEY(course1D) REFERENCES course(id),
    role VARCHAR(20) NOT NULL DEFAULT 'student' CHECK (role IN ('student', 'teacher')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    ON DELETE CASCADE
    ON UPDATE CASCADE
);