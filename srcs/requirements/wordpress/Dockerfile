# # 베이스 이미지를 선택합니다. 원하는 PHP 버전을 선택하세요.
# FROM php:7.4-fpm

# # 필요한 패키지 및 도구를 설치합니다.
# RUN apt-get update && apt-get install -y \
#     curl \
#     wget \
#     unzip \
#     libfreetype6-dev \
#     libjpeg62-turbo-dev \
#     libpng-dev \
#     libzip-dev \
#     && docker-php-ext-configure gd --with-freetype --with-jpeg \
#     && docker-php-ext-install -j$(nproc) gd mysqli pdo pdo_mysql zip

# # wp-cli를 다운로드하고 설치합니다. (wp cli : cli 로 wordpress 사용)
# RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -O /usr/local/bin/wp && chmod +x /usr/local/bin/wp
# # run_wordpress.sh 파일을 복사합니다.
# COPY ./tools/run_wordpress.sh /var/www/html
# RUN chmod +x /var/www/html/run_wordpress.sh
# RUN chown www-data:www-data run_wordpress.sh
# # php.ini 파일을 복사하여 컨테이너 내에 php.ini로 지정합니다.
# COPY ./tools/php.ini /usr/local/etc/php/php.ini
# # wordpress download and install. 언어는 영어로 설정. 파일 권한을 www-data 도 접근할 수 있도록 변경.
# RUN wp core download --allow-root --path=/var/www/html/wordpress --locale=en_US && chown -R www-data:www-data /var/www/html
# # wp-config.php 파일을 복사합니다.
# COPY ./conf/wp-config.php /var/www/html/wordpress/wp-config.php 
# # 포트를 노출할 수 있습니다. 웹 서버 (예: Nginx)와 연결하기 위해 사용됩니다.
# EXPOSE 9000
# # 컨테이너 실행 시 run_wordpress.sh(wordpress 사이트 설치 및 PHP-FPM 실행) 실행 
# CMD ["/var/www/html/run_wordpress.sh"]

# 베이스 이미지를 Alpine Linux 3.13으로 선택합니다.
# FROM alpine:3.13
# # 필요한 패키지 및 도구를 설치합니다.
# RUN apk update && apk add --no-cache \
#     curl \
#     wget \
#     unzip \
#     freetype-dev \
#     libjpeg-turbo-dev \
#     libpng-dev \
#     libzip-dev \
#     php7-fpm \
#     php7-gd \
#     php7-mysqli \
#     php7-pdo \
#     php7-pdo_mysql \
#     php7-zip \
#     php7-dev \
#     php7-phar \
#     php7-json
# # php-fpm 설정에 필요한 파일 복사
# COPY ./conf/php-fpm/www.conf /etc/php7/php-fpm.d
# # wp-cli를 다운로드하고 설치합니다. (wp cli : cli 로 wordpress 사용)
# RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -O /usr/local/bin/wp && chmod +x /usr/local/bin/wp
# # run_wordpress.sh 파일을 복사합니다.
# RUN mkdir -p /var/www/html /usr/local/etc/php
# COPY ./tools/run_wordpress.sh /var/www/html
# RUN chmod +x /var/www/html/run_wordpress.sh 
# # wordpress 설치. 언어는 영어로 설정. 파일 권한을 www-data 도 접근할 수 있도록 변경.
# RUN wp core download --allow-root --path=/var/www/html/wordpress --locale=en_US
# # wp-config.php 파일을 복사합니다.
# COPY ./conf/wordpress/wp-config.php /var/www/html/wordpress/wp-config.php 
# # 포트를 노출할 수 있습니다. 웹 서버 (예: Nginx)와 연결하기 위해 사용됩니다.
# EXPOSE 9000
# # 컨테이너 실행 시 run_wordpress.sh(wordpress 사이트 설치 및 PHP-FPM 실행) 실행 
# CMD ["sh", "/var/www/html/run_wordpress.sh"]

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
COPY ./conf/php-fpm/www.conf /etc/php7/php-fpm.d
# wp-cli를 다운로드하고 설치합니다. (wp cli : cli 로 wordpress 사용)
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -O /usr/local/bin/wp && chmod +x /usr/local/bin/wp
# run_wordpress.sh 파일을 복사합니다.
RUN mkdir -p /var/www/html /usr/local/etc/php
COPY ./tools/run_wordpress.sh /var/www/html
RUN chmod +x /var/www/html/run_wordpress.sh 
# wordpress 설치. 언어는 영어로 설정. 파일 권한을 www-data 도 접근할 수 있도록 변경.
RUN wp core download --allow-root --path=/var/www/html/wordpress --locale=en_US
# wp-config.php 파일을 복사합니다.
# COPY ./conf/wordpress/wp-config.php /var/www/html/wordpress/wp-config.php 
WORKDIR /var/www/html/wordpress
RUN mv wp-config-sample.php wp-config.php
# FIX !!! ========================================================== 환경 변수를 사용하기 위해 sh 로 실행해야함
RUN sed -i "s/'database_name_here'/'wordpress'/g" wp-config.php && \
    sed -i "s/'username_here'/'wordpress'/g" wp-config.php && \
    sed -i "s/'password_here'/'wordpress'/g" wp-config.php && \
    sed -i "s/'localhost'/'mariadb'/g" wp-config.php
# 포트를 노출할 수 있습니다. 웹 서버 (예: Nginx)와 연결하기 위해 사용됩니다.
EXPOSE 9000
# docker 에서도 signal 을 받을 수 있도록 dump-init 를 이용
ENTRYPOINT ["/usr/bin/dumb-init", "--"]
# 컨테이너 실행 시 run_wordpress.sh(wordpress 사이트 설치 및 PHP-FPM 실행) 실행 
CMD ["sh", "/var/www/html/run_wordpress.sh"]