#!/usr/bin/env bash
# ============================================================
# الدرس 8: Nginx + PHP-FPM
# Lesson 8: Nginx with PHP-FPM
# ربط Nginx بـ PHP-FPM، والـ server block الكامل للارافيل، وأكواد الأخطاء.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- الـ server block الكامل للارافيل
# التفاصيل في الملف: configs/myapp.nginx.conf

# --- اختبر وطبّق
sudo nginx -t
sudo systemctl reload nginx

# --- PHP-FPM شغال؟
pgrep -a php-fpm

# --- اختبر الرد وملف .env (لازم 403)
curl -sI http://myapp.example.com/ | head -3
curl -s -o /dev/null -w '%{http_code}\n' http://myapp.example.com/.env

# --- لو طلع 502: شغّل PHP-FPM
sudo systemctl start php8.3-fpm
sudo tail -n 1 /var/log/nginx/error.log
