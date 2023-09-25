# 베이스 이미지를 Alpine Linux 3.17로 선택
FROM alpine:3.17
# 필요한 패키지를 설치합니다. (nginx 설치, openssl tls 인증서 및 키 생성)
RUN apk update && apk add --no-cache nginx openssl
# TLS 키와 인증서를 생성합니다.
RUN openssl req -x509 -days 365 -nodes -newkey rsa:2048 -keyout /etc/nginx/tls.pem -out /etc/nginx/tls.crt -subj "/C=/ST=/L=/O=/OU=/CN=/emailAddress="
# Nginx logs 파일 심볼릭 링크 생성 (도커에서 Nginx log 를 보기 위해서)
RUN ln -sf /dev/stdout /var/log/nginx/access.log && ln -sf /dev/stderr /var/log/nginx/error.log
# Nginx 설정 파일 복사
COPY ./conf/default.conf /etc/nginx/http.d/default.conf
# /run/nginx 디렉토리를 생성합니다.
RUN mkdir -p /run/nginx
# 포트 노출
EXPOSE 443
# Nginx 실행
CMD ["nginx", "-g", "daemon off;"]