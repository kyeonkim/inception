# 베이스 이미지를 Alpine Linux 3.17로 선택
FROM alpine:3.17
# 필요한 패키지 및 도구를 설치
RUN apk update && apk add --no-cache \
    curl \
    wget \
    unzip \
    freetype-dev \
    libjpeg-turbo-dev \
    libpng-dev \
    libzip-dev \
    dumb-init \
    php81 \
    php81-fpm \
    php81-openssl \
    php81-pdo_mysql \
    php81-mbstring \
    php81-opcache \
    php81-gd \
    php81-mysqli \
    php81-zlib \
    php81-curl \
    php81-phar \
    php81-json
# php-fpm 설정에 필요한 파일 복사
COPY ./conf/www.conf /etc/php81/php-fpm.d/
# wp-cli를 다운로드하고 설치
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -O /usr/local/bin/wp && chmod +x /usr/local/bin/wp
# run_wordpress.sh 파일을 복사
RUN mkdir -p /var/www/html /usr/local/etc/php
COPY ./tools/run_wordpress.sh /var/www/html
RUN chmod +x /var/www/html/run_wordpress.sh 
# wordpress 설치. 언어는 영어로 설정
WORKDIR /var/www/html/wordpress
RUN wp core download --allow-root --locale=en_US
# 환경 변수 가져오기
ARG WORDPRESS_DB_NAME \
    WORDPRESS_DB_USER \
    WORDPRESS_DB_PASSWORD \
    WORDPRESS_DB_HOST
# wp-config.php 파일 생성
RUN wp config create \
--dbname=${WORDPRESS_DB_NAME} \
--dbuser=${WORDPRESS_DB_USER} \
--dbpass=${WORDPRESS_DB_PASSWORD} \
--dbhost=${WORDPRESS_DB_HOST} \
--skip-check
# 노출한 포트를 표시
EXPOSE 9000
# shell script 실행 중에도 signal 을 받을 수 있도록 dump-init 을 이용
ENTRYPOINT ["/usr/bin/dumb-init", "--"]
# 컨테이너 실행 시 run_wordpress.sh(wordpress 사이트 설치 및 PHP-FPM 실행) 실행 
CMD ["sh", "/var/www/html/run_wordpress.sh"]