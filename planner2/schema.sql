CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    lives INTEGER DEFAULT 3,
    invest_balance DECIMAL(10, 2) DEFAULT 0.00,
    is_subscribed BOOLEAN DEFAULT FALSE
);

CREATE TABLE Tasks (
    task_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES Users(user_id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    deadline TIMESTAMP NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE Subscriptions (
    sub_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES Users(user_id) ON DELETE CASCADE,
    amount DECIMAL(10, 2) NOT NULL,
    invested_amount DECIMAL(10, 2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Users (name, email, lives, invest_balance, is_subscribed) VALUES
('Иван Иванов', 'ivan@example.com', 3, 0.00, FALSE),
('Мария Петрова', 'maria@example.com', 2, 39.90, TRUE),
('Алексей Смирнов', 'alex@example.com', 3, 0.00, FALSE);

INSERT INTO Tasks (user_id, title, deadline, is_completed) VALUES
(1, 'Сдать дипломный проект', '2026-06-01 12:00:00', FALSE),
(1, 'Купить продукты', '2026-05-30 18:00:00', TRUE),
(2, 'Записаться в зал', '2026-05-25 10:00:00', FALSE);

INSERT INTO Subscriptions (user_id, amount, invested_amount) VALUES
(2, 399.00, 39.90);

SELECT name, email, lives FROM Users WHERE lives < 3;

INSERT INTO Tasks (user_id, title, deadline, is_completed) 
VALUES (1, 'Позвонить маме', '2026-06-05 20:00:00', FALSE);

UPDATE Tasks SET is_completed = TRUE WHERE task_id = 1;

DELETE FROM Tasks WHERE deadline < CURRENT_TIMESTAMP AND is_completed = FALSE;

SELECT Users.name, Tasks.title, Tasks.deadline
FROM Users
JOIN Tasks ON Users.user_id = Tasks.user_id
WHERE Tasks.is_completed = FALSE;