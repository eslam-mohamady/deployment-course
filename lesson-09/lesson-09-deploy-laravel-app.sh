#!/usr/bin/env bash
# ============================================================
# الدرس 9: نشر تطبيق Laravel
# Lesson 9: Deploying a Laravel app
# نشر تطبيق Laravel: git وcomposer وملف env والـ migrations والصلاحيات.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- نزّل الكود
cd /var/www
git clone https://github.com/YOU/myapp.git
cd myapp

# --- ثبّت الحزم
composer install --no-dev --optimize-autoloader

# --- ملف .env
cp .env.example .env
# APP_ENV=production
# APP_DEBUG=false
# DB_DATABASE=myapp

# --- مفتاح التطبيق
php artisan key:generate

# --- الجداول
php artisan migrate --force

# --- الصلاحيات (مثال، محتاج root)
sudo chown -R www-data:www-data storage bootstrap/cache
chmod -R ug+rwx storage bootstrap/cache

# --- رابط التخزين
php artisan storage:link

# --- الـ cache
php artisan config:cache
php artisan route:cache
php artisan view:cache
