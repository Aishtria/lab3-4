# SE2 Lab 3 – MySQL Setup & Data Modeling

## Overview
This folder contains all files and setup for Lab 3: MySQL database for mental health app + initial Node.js API preparation.

## Lab Steps (Automated where possible)

### Part 1-3: MySQL Installation & Verification (Manual)
1. Download MySQL Installer from https://dev.mysql.com/downloads/installer/ (mysql-installer-community).
2. Install with Developer Default: MySQL Server, Workbench (optional), Shell.
3. Config: Development Computer, Port 3306, Strong Password Encryption, set root password.
4. Verify: `mysql --version` or full path.
5. Login: `mysql -u root -p`

**Screenshots needed: version, login.**

### Part 4-8: Database & Data (Use SQL script below)
In MySQL CLI:
```sql
-- Run this in MySQL after login
CREATE DATABASE mental_health_db;
USE mental_health_db;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE mood_entries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  mood_text TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE ai_responses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  mood_entry_id INT,
  ai_message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (mood_entry_id) REFERENCES mood_entries(id)
);

SHOW TABLES;

-- Sample data (replace 'YOUR FULLNAME')
INSERT INTO users (full_name) VALUES ('YOUR FULLNAME');
INSERT INTO mood_entries (user_id, mood_text) VALUES (1, 'Feeling anxious about deadlines');
INSERT INTO ai_responses (mood_entry_id, ai_message) VALUES (1, 'It is okay to feel overwhelmed. Take one step at a time.');

-- Test JOIN
SELECT u.full_name, m.mood_text, a.ai_message
FROM users u
JOIN mood_entries m ON u.id = m.user_id
JOIN ai_responses a ON m.id = a.mood_entry_id;
```

**Screenshots needed: DB created, tables, JOIN result.**

### Part 10: API Setup (Automated below)
1. `cd SE2-Lab3/api-server`
2. `npm install`
3. Edit `.env` with your DB_PASSWORD.
4. `node server.js`
5. Test: http://localhost:3000/test-db

**Screenshot needed: API response.**

## ERD
- users (1) → mood_entries (many)
- mood_entries (1) → ai_responses (1)

## Files Created
- `api-server/package.json`
- `api-server/.env` (EDIT PASSWORD!)
- `api-server/db.js`
- `api-server/server.js`
- `api-server/.gitignore`

## Submission
Email screenshots to seperror@gmail.com.

