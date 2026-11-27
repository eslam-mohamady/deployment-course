#!/usr/bin/env bash
# ============================================================
# الدرس 4: تأمين السيرفر
# Lesson 4: Securing the server
# تأمين السيرفر: مستخدم عادي، مفاتيح SSH، وfirewall. الأوامر اللي عليها "مثال" محتاجة root.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- مستخدم جديد بصلاحيات sudo (مثال، محتاج root)
adduser deploy
usermod -aG sudo deploy
su - deploy

# --- اعمل مفتاح SSH على جهازك
ssh-keygen -t ed25519 -C deploy@laptop

# --- المفتاح العام والخاص
ls -l id_ed25519*
cat id_ed25519.pub

# --- ارفع المفتاح للسيرفر
ssh-copy-id deploy@SERVER_IP

# --- صلاحيات مجلد ssh (مهمة)
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys

# --- اقفل الباسوورد والـ root في sshd_config (مثال)
sudo nano /etc/ssh/sshd_config
# PasswordAuthentication no
# PermitRootLogin no
sudo systemctl restart ssh

# --- الـ firewall (مثال، محتاج root)
sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
sudo ufw status
