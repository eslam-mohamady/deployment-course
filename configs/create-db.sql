-- الدروس 6 و 13: داتابيز ومستخدم مخصوص للتطبيق
-- شغّله: sudo mysql < create-db.sql
-- غيّر CHANGE_ME لباسوورد قوي، وعمره ما يتحط على git.
CREATE DATABASE IF NOT EXISTS myapp CHARACTER SET utf8mb4;
CREATE USER IF NOT EXISTS 'myapp_user'@'localhost' IDENTIFIED BY 'CHANGE_ME';
GRANT ALL PRIVILEGES ON myapp.* TO 'myapp_user'@'localhost';
FLUSH PRIVILEGES;
