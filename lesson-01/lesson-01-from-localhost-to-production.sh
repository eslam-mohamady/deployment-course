#!/usr/bin/env bash
# ============================================================
# الدرس 1: من localhost للـ production
# Lesson 1: From localhost to production
# أوامر بتعرّفك على السيرفر وعلى الفرق بين جهازك والـ production. اتنفّذت كلها في الفيديو.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- اعرف أنت على أنهي سيرفر وبأنهي مستخدم
whoami
hostname
uname -srm

# --- نسخة النظام
cat /etc/os-release | head -4

# --- مدة التشغيل وعدد الأنوية
uptime -p
nproc

# --- شوف الدومين بيشاور على أنهي IP
dig +short laravel.com A

# --- كود الاستجابة من الموقع
curl -so /dev/null -w '%{http_code}\n' https://laravel.com

# --- هيدر الاستجابة من Nginx
curl -sI https://nginx.org | head -5

# --- شهادة HTTPS (مين أصدرها وتاريخ الانتهاء)
curl -svI https://nginx.org 2>&1 | grep -E 'SSL conn|subject|expire|issuer'
