#!/bin/bash

sed -i "s/'database_name_here'/'$WORDPRESS_DB_NAME'/g" wp-config.php
sed -i "s/'username_here'/'$WORDPRESS_DB_USER'/g" wp-config.php
sed -i "s/'password_here'/'$WORDPRESS_DB_PASSWORD'/g" wp-config.php
sed -i "s/'localhost'/'$WORDPRESS_DB_HOST'/g" wp-config.php

# WordPress를 사이트를 설치
wp core install --allow-root --path=/var/www/html/wordpress --url=http://localhost --title="Hello 42 Seoul" --admin_user=$WORDPRESS_ADMIN_USER --admin_password=$WORDPRESS_ADMIN_PASSWORD --admin_email=$WORDPRESS_ADMIN_EMAIL
wp user create $WORDPRESS_USER $WORDPRESS_EMAIL --role=author --user_pass=$WORDPRESS_PASSWORD

# php-fpm을 포그라운드에서 실행
php-fpm7 -F