# WordPress를 사이트를 설치
wp core install --allow-root --path=/var/www/html/wordpress --url=https://kyeonkim.42.fr --title="Hello 42 Seoul" --admin_user=$WORDPRESS_ADMIN_USER --admin_password=$WORDPRESS_ADMIN_PASSWORD --admin_email=$WORDPRESS_ADMIN_EMAIL
wp user create $WORDPRESS_USER $WORDPRESS_EMAIL --role=author --user_pass=$WORDPRESS_PASSWORD
# php-fpm을 포그라운드에서 실행
php-fpm81 -F