#!/usr/bin/env bash
# ============================================================
# الدرس 13: المشروع التطبيقي (Capstone)
# Lesson 13: Capstone: deploy from zero
# مشروع الكورس: من سيرفر فاضي لموقع شغال بـ HTTPS. الجزء الأول تجهيز السيرفر، والتاني التطبيق.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- الجزء الأول: السيرفر (مثال، محتاج root)
ssh root@SERVER_IP
apt update && apt upgrade -y
adduser deploy && usermod -aG sudo deploy

# --- مفتاح SSH وقفل الباسوورد
ssh-keygen -t ed25519 -C deploy@laptop
ssh-copy-id deploy@SERVER_IP

# --- الـ firewall
sudo ufw allow OpenSSH
sudo ufw allow 'Nginx Full'
sudo ufw enable

# --- التثبيت
sudo apt install -y nginx mysql-server php8.3-fpm php8.3-{mysql,xml,mbstring,curl,zip}
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer

# --- داتابيز ومستخدم للتطبيق
# التفاصيل في الملف: configs/create-db.sql

# --- الجزء التاني: التطبيق
cd /var/www && git clone https://github.com/YOU/myapp.git && cd myapp
composer install --no-dev --optimize-autoloader
cp .env.example .env
php artisan key:generate
php artisan migrate --force
php artisan storage:link
php artisan config:cache && php artisan route:cache

# --- بعدها: server block (درس 8)، الدومين وHTTPS (درس 10)، Supervisor و cron (درس 11)، deploy.sh (درس 12)
# see lessons 8, 10, 11 and 12
