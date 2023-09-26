# 베이스 이미지를 Alpine Linux 3.15으로 선택합니다. 3.16 부터 8.1 을 사용하다보니 최신버전보다 한단계 낮은 버전 사용.
FROM alpine:3.15
# 필요한 패키지 및 도구를 설치합니다.
RUN apk update && apk add --no-cache \
    curl \
    wget \
    unzip \
    freetype-dev \
    libjpeg-turbo-dev \
    libpng-dev \
    libzip-dev \
    dumb-init \
    php7 \
    php7-fpm \
    php7-opcache \
    php7-gd \
    php7-mysqli \
    php7-zlib \
    php7-curl \
    php7-phar \
    php7-json \
    php7-mbstring
# php-fpm 설정에 필요한 파일 복사
COPY ./conf/www.conf /etc/php7/php-fpm.d
# wp-cli를 다운로드하고 설치합니다. (wp cli : cli 로 wordpress 사용)
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -O /usr/local/bin/wp && chmod +x /usr/local/bin/wp
# run_wordpress.sh 파일을 복사합니다.
RUN mkdir -p /var/www/html /usr/local/etc/php
COPY ./tools/run_wordpress.sh /var/www/html
RUN chmod +x /var/www/html/run_wordpress.sh 
# wordpress 설치. 언어는 영어로 설정. 파일 권한을 www-data 도 접근할 수 있도록 변경.
WORKDIR /var/www/html/wordpress
RUN wp core download --allow-root --locale=en_US
# 환경 변수 가져오기
ARG WORDPRESS_DB_NAME \
    WORDPRESS_DB_USER \
    WORDPRESS_DB_PASSWORD \
    WORDPRESS_DB_HOST \
    WORDPRESS_ADMIN_USER \
    WORDPRESS_ADMIN_PASSWORD \
    WORDPRESS_ADMIN_EMAIL \
    WORDPRESS_USER \
    WORDPRESS_EMAIL \
    WORDPRESS_PASSWORD
# wp-config.php 파일 생성
RUN wp config create \
--dbname=${WORDPRESS_DB_NAME} \
--dbuser=${WORDPRESS_DB_USER} \
--dbpass=${WORDPRESS_DB_PASSWORD} \
--dbhost=${WORDPRESS_DB_HOST} \
--skip-check
# 포트 노출. 웹 서버 (예: Nginx)와 연결하기 위해 사용
EXPOSE 9000
# shell script 실행 중에도 signal 을 받을 수 있도록 dump-init 을 이용
ENTRYPOINT ["/usr/bin/dumb-init", "--"]
# 컨테이너 실행 시 run_wordpress.sh(wordpress 사이트 설치 및 PHP-FPM 실행) 실행 
CMD ["sh", "/var/www/html/run_wordpress.sh"]