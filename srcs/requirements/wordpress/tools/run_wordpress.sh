#!/bin/bash

# WordPress를 설치합니다.
wp core install --allow-root --path=/var/www/html/wordpress --url=http://localhost --title="Your WordPress Site" --admin_user=admin --admin_password=adminpassword --admin_email=admin@example.com

# php-fpm을 백그라운드에서 실행합니다.
php-fpm -F