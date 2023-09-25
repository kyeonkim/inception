#!/bin/bash

# FIX ================= heathcheck 하는 걸로 변경해야함
sleep 5

# WordPress를 사이트를 설치
wp core install --allow-root --path=/var/www/html/wordpress --url=http://localhost --title="Your WordPress Site" --admin_user=admin --admin_password=adminpassword --admin_email=admin@example.com

# php-fpm을 포그라운드에서 실행
php-fpm7 -F