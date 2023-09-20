# 베이스 이미지를 선택합니다. 원하는 PHP 버전을 선택하세요.
FROM php:7.4-fpm

# 필요한 패키지 및 도구를 설치합니다.
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    unzip \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    libzip-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd mysqli pdo pdo_mysql zip

# WordPress를 다운로드하고 설치합니다.
# WORKDIR /var/www/html
# RUN wget https://wordpress.org/latest.tar.gz \
#     && tar -xzvf latest.tar.gz \
#     && rm latest.tar.gz \
#     && chown -R www-data:www-data /var/www/html

# wp-cli를 다운로드하고 설치합니다. (wp cli : cli 로 wordpress 사용)
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -O /usr/local/bin/wp && chmod +x /usr/local/bin/wp


# run_wordpress.sh 파일을 복사합니다.
COPY ./tools/run_wordpress.sh /var/www/html
RUN chmod +x /var/www/html/run_wordpress.sh
RUN chown www-data:www-data run_wordpress.sh

# php.ini 파일을 복사하여 컨테이너 내에 php.ini로 지정합니다.
COPY ./tools/php.ini /usr/local/etc/php/php.ini

RUN wp core download --allow-root --path=/var/www/html/wordpress --locale=en_US && chown -R www-data:www-data /var/www/html

# wp-config.php 파일을 복사합니다.
COPY ./conf/wp-config.php /var/www/html/wordpress/wp-config.php 

CMD ["/var/www/html/run_wordpress.sh"]

# 포트를 노출할 수 있습니다. 웹 서버 (예: Nginx)와 연결하기 위해 사용됩니다.
EXPOSE 9000
# 컨테이너가 실행될 때 PHP-FPM을 시작합니다.
# CMD ["php-fpm", "-F"]