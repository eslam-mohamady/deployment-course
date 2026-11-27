#!/usr/bin/env bash
# ============================================================
# الدرس 5: PHP 8.3 وComposer
# Lesson 5: PHP 8.3 and Composer
# تثبيت PHP 8.3 وComposer، والـ extensions اللي Laravel محتاجها.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- تحديث النظام (مثال)
sudo apt update
sudo apt upgrade -y

# --- ضيف مستودع PHP وثبّت PHP-FPM (مثال)
sudo add-apt-repository ppa:ondrej/php -y
sudo apt install -y php8.3-fpm php8.3-cli

# --- حالة PHP-FPM
systemctl status php8.3-fpm

# --- نسخة PHP
php -v | head -2

# --- الـ extensions المطلوبة للارافيل
php -m | grep -E '^(mbstring|xml|curl|zip|bcmath|mysqlnd|pdo_mysql|openssl|tokenizer)$'

# --- نسخة Composer
composer --version

# --- ثبّت حزم المشروع للـ production
composer install --no-dev --optimize-autoloader

# --- لا تشغّل composer بـ sudo
# wrong: sudo composer install
# right: composer install
