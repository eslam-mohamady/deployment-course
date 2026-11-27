#!/usr/bin/env bash
# ============================================================
# الدرس 3: الأوامر والصلاحيات
# Lesson 3: Commands and permissions
# الأوامر اليومية للشغل في التيرمنال، وإزاي تقرا وتغيّر الصلاحيات.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- فين أنا وإيه الفايلات
pwd
ls -la

# --- أنا مين وفي أنهي جروبات
id

# --- اعمل فولدر وفايل
mkdir app
touch app/index.php
echo 'Hello Laravel' > app/hello.txt

# --- اقرا فايل
cat app/hello.txt

# --- انسخ وانقل واحذف
cp app/hello.txt app/copy.txt
mv app/copy.txt app/backup.txt
rm app/backup.txt

# --- دوّر جوه فايل
grep -n server app/site.conf

# --- حجم فولدر ومساحة القرص
du -sh app
df -h /

# --- الصلاحيات بالتفصيل
ls -l app
stat -c '%a %A %U:%G %n' app/*

# --- غيّر الصلاحيات
chmod 640 app/notes.txt
chmod -R 775 app/storage

# --- غيّر المالك (محتاج root)
sudo chown root app/notes.txt
