#!/usr/bin/env bash
# ============================================================
# الدرس 6: MySQL
# Lesson 6: MySQL
# تثبيت MySQL، وعمل داتابيز ومستخدم مخصوص للتطبيق. غيّر الباسوورد في كل مرة.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- تثبيت MySQL (مثال)
sudo apt install -y mysql-server
systemctl status mysql

# --- شوف المستخدمين
mysql -u root -e 'SELECT User, Host FROM mysql.user;'

# --- النسخة والمستخدم الحالي
mysql -u root -e 'SELECT VERSION();'
mysql -u root -e 'SELECT USER(), CURRENT_USER();'

# --- اعمل الداتابيز
mysql -u root -e 'CREATE DATABASE shop;'
mysql -u root -e 'SHOW DATABASES;'

# --- مستخدم مخصوص للتطبيق (غيّر الباسوورد!)
mysql -u root -e "CREATE USER 'shop_user'@'localhost' IDENTIFIED BY 'CHANGE_ME_strong_password';"
mysql -u root -e "GRANT ALL PRIVILEGES ON shop.* TO 'shop_user'@'localhost'; FLUSH PRIVILEGES;"

# --- اتأكد من الصلاحيات
mysql -u root -e "SHOW GRANTS FOR 'shop_user'@'localhost';"

# --- جرّب الدخول بالمستخدم الجديد
mysql -u shop_user -p -e 'SHOW DATABASES;'

# --- بيانات الاتصال في .env
# التفاصيل في الملف: configs/env.production.example

# --- بناء الجداول
php artisan migrate
