# SE2 Lab 3 TODO - Run these steps

## Manual Steps (Do these now for full lab)

### 1. MySQL Setup (20pts + 20pts)
- Download/install MySQL: https://dev.mysql.com/downloads/installer/ (Developer Default)
- CMD: `mysql --version` → screenshot
- `mysql -u root -p` (pass: 58612023) → screenshot `mysql>`
- Paste & run this SQL:
```
CREATE DATABASE IF NOT EXISTS mental_health_db;
USE mental_health_db;
[rest from setup.sql]
```
- Screenshot: `SHOW TABLES;`, JOIN SELECT → screenshots

### 2. API Setup (20pts)
- Edit .env: DB_PASSWORD=58612023 (already templated)
- CMD: `cd "C:\Users\TRISHIA SORIANO\Desktop\SE2-Lab3\api-server"`
- `npm install` (done)
- `node server.js`
- Browser: http://localhost:3000/test-db → `{"status":"DB Connected Successfully!","rows":[{"test":1}]}` → screenshot

### 3. Submit
Email 5 screenshots to seperror@gmail.com

**Lab done after API test passes!**

