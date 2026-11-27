#!/bin/bash
# الدرس 12: سكريبت النشر. حطه في /var/www/myapp ثم: chmod +x deploy.sh && ./deploy.sh
set -e
cd /var/www/myapp
php artisan down
git pull origin main
composer install --no-dev --optimize-autoloader
php artisan migrate --force
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan queue:restart
php artisan up
