#!/usr/bin/env bash
# ============================================================
# الدرس 7: أساسيات Nginx
# Lesson 7: Nginx basics
# أساسيات Nginx: التثبيت، المواقع، واختبار الإعداد قبل أي reload.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- تثبيت وتشغيل Nginx (مثال)
sudo apt install -y nginx
sudo systemctl start nginx
sudo systemctl status nginx

# --- اتأكد إنه بيرد
curl -sI http://127.0.0.1 | head -4

# --- فعّل موقع (symlink)
sudo ln -s /etc/nginx/sites-available/mysite /etc/nginx/sites-enabled/mysite

# --- اختبر الإعداد قبل أي reload
sudo nginx -t

# --- طبّق الإعداد من غير ما توقف الموقع
sudo nginx -s reload

# --- جرّب موقع بالـ Host header
curl -s -H 'Host: mysite.local' http://127.0.0.1

# --- لوجات Nginx
sudo tail -n 3 /var/log/nginx/access.log
sudo tail -n 2 /var/log/nginx/error.log
