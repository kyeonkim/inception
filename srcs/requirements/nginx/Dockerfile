# 베이스 이미지를 Alpine Linux 3.17로 선택
FROM alpine:3.17
# 필요한 패키지 설치
RUN apk update && apk add --no-cache nginx openssl dumb-init gettext
# TLS 키와 인증서를 생성
RUN openssl req -x509 -days 365 -nodes -newkey rsa:2048 -keyout /etc/nginx/tls.pem -out /etc/nginx/tls.crt -subj "/C=/ST=/L=/O=/OU=/CN=/emailAddress="
# Nginx logs 파일 심볼릭 링크 생성 (도커에서 Nginx log 를 보기 위해서)
RUN ln -sf /dev/stdout /var/log/nginx/access.log && ln -sf /dev/stderr /var/log/nginx/error.log
# Nginx 설정 파일 복사
RUN mkdir -p /etc/nginx/temp.http.d
COPY ./conf/default.conf /etc/nginx/temp.http.d
# /run/nginx 디렉토리를 생성
RUN mkdir -p /run/nginx
COPY ./tools/run_nginx.sh /run/nginx
RUN chmod +x /run/nginx/run_nginx.sh
# 노출한 포트를 표시
EXPOSE 443
# shell script 실행 중에도 signal 을 받을 수 있도록 dump-init 을 이용
ENTRYPOINT ["/usr/bin/dumb-init", "--"]
# Nginx 실행
# CMD ["nginx", "-g", "daemon off;"]
CMD ["sh", "/run/nginx/run_nginx.sh"]