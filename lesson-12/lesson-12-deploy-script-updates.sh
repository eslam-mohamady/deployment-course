#!/usr/bin/env bash
# ============================================================
# الدرس 12: سكريبت النشر والتحديثات
# Lesson 12: Deploy script, updates and checklist
# سكريبت النشر، التحديث الآمن، واستكشاف الأخطاء.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- deploy.sh كامل
# التفاصيل في الملف: configs/deploy.sh

# --- شغّله
chmod +x deploy.sh
./deploy.sh

# --- وضع الصيانة
php artisan down
php artisan up

# --- نشر من غير توقف: بدّل الـ symlink للإصدار الجديد
ln -sfn releases/r2 current

# --- ارجع للإصدار القديم بنفس السرعة
ln -sfn releases/r1 current

# --- 404: الصفحة مش موجودة. راجع routes و try_files
curl -s -o /dev/null -w '%{http_code}\n' http://myapp.example.com/nope

# --- 403: ممنوع. راجع الصلاحيات و root
ls -ld /var/www/myapp/public

# --- 500: مشكلة في التطبيق. اقرا اللوج
tail -n 20 storage/logs/laravel.log

# --- 502: Nginx مش واصل لـ PHP-FPM
sudo systemctl status php8.3-fpm
