#!/usr/bin/env bash
# ============================================================
# الدرس 2: Linux وSSH والفايلات
# Lesson 2: Linux, SSH and the filesystem
# أوامر التنقل في Linux، وفولدرات النظام، والاتصال بـ SSH.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- نسخة الكيرنل
uname -a

# --- صلاحيات passwd و shadow
ls -l /etc/passwd /etc/shadow

# --- نسخة SSH
ssh -V

# --- جرّب الاتصال بـ GitHub بالمفتاح
ssh -T git@github.com

# --- روح للهوم وشوف المسار
cd ~ && pwd
echo $HOME

# --- فولدرات النظام الأساسية
ls -F /
ls /etc
ls /var
ls /home

# --- اللوجات والتحديثات
ls /var/log
tail -n 2 /var/log/dpkg.log
