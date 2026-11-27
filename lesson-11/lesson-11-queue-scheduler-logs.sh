#!/usr/bin/env bash
# ============================================================
# الدرس 11: Queue وScheduler وLogs
# Lesson 11: Queue workers, scheduler and logs
# تشغيل الـ queue والـ scheduler في الخلفية، ومتابعة اللوجات.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- شغّل الـ worker يدوي للتجربة
php artisan queue:work --stop-when-empty

# --- إعداد Supervisor (مثال)
# التفاصيل في الملف: configs/laravel-worker.conf

# --- فعّل الإعداد
sudo supervisorctl reread
sudo supervisorctl update
sudo supervisorctl status

# --- سطر cron للـ scheduler
crontab -e
# * * * * * cd /var/www/myapp && php artisan schedule:run >> /dev/null 2>&1

# --- شوف المهام المجدولة
php artisan schedule:list
php artisan schedule:run

# --- بعد كل نشر: أعد تشغيل الـ workers
php artisan queue:restart

# --- اللوجات
tail -f storage/logs/laravel.log
sudo tail -f /var/log/nginx/error.log
