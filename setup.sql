-- SE2 Lab 3: Mental Health DB Setup
-- Run in MySQL CLI after: mysql -u root -p

CREATE DATABASE IF NOT EXISTS mental_health_db;
USE mental_health_db;

-- Drop tables if exist (for reset)
DROP TABLE IF EXISTS ai_responses;
DROP TABLE IF EXISTS mood_entries;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE mood_entries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  mood_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE ai_responses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  mood_entry_id INT NOT NULL,
  ai_message TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (mood_entry_id) REFERENCES mood_entries(id) ON DELETE CASCADE
);

-- Sample data
INSERT INTO users (full_name) VALUES ('John Doe');
INSERT INTO mood_entries (user_id, mood_text) VALUES (1, 'Feeling anxious about deadlines');
INSERT INTO ai_responses (mood_entry_id, ai_message) VALUES (1, 'It is okay to feel overwhelmed. Take one step at a time.');

-- Verify
SHOW TABLES;
SELECT u.full_name, m.mood_text, a.ai_message
FROM users u
JOIN mood_entries m ON u.id = m.user_id
JOIN ai_responses a ON m.id = a.mood_entry_id;

