#!/usr/bin/env bash
# ============================================================
# الدرس 10: الدومين وDNS وHTTPS
# Lesson 10: Domain, DNS and HTTPS
# ربط الدومين بالسيرفر وتفعيل HTTPS بشهادة مجانية.
# ============================================================
# ملف تدريب: انسخ الأوامر واحد واحد وانت بتتابع الفيديو.
# غيّر SERVER_IP و myapp.example.com و CHANGE_ME بقيمك.
# الأوامر اللي عليها "مثال" محتاجة root على سيرفر حقيقي.

echo "ده ملف تدريب. شغّل الأوامر واحد واحد، وامسح السطر ده لو عايز تشغّله كله."
exit 0

# --- سجلات DNS عند الشركة (مثال)
# التفاصيل في الملف: configs/dns-records.txt

# --- اتأكد إن الدومين بيشاور على السيرفر
dig +short myapp.example.com A

# --- غيّر server_name في Nginx
# server_name myapp.example.com www.myapp.example.com;

# --- اختبر وطبّق
sudo nginx -t
sudo systemctl reload nginx

# --- HTTPS بشهادة Let's Encrypt (مثال)
sudo apt install -y certbot python3-certbot-nginx
sudo certbot --nginx -d myapp.example.com -d www.myapp.example.com

# --- جرّب التجديد التلقائي
sudo certbot renew --dry-run

# --- اتأكد من التحويل لـ HTTPS
curl -sI http://myapp.example.com | grep -E 'HTTP|Location'
