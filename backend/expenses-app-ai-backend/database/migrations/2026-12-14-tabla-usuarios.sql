CREATE TABLE users (
    id BINARY(16) NOT NULL,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(150) NOT NULL,
    email VARCHAR(90) NOT NULL,
    password VARCHAR(110) NOT NULL,

    PRIMARY KEY (id),
    UNIQUE KEY uk_users_email (email)
);