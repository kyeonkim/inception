FROM nginx:alpine
# 필요한 패키지를 설치합니다. (bash 디버깅 - delete 필요, openssl tls 인증서 및 키 생성)
RUN apk update && apk add bash
RUN apk --no-cache add openssl
# TLS 키와 인증서를 생성합니다.
RUN openssl req -x509 -days 365 -nodes -newkey rsa:2048 -keyout /etc/nginx/tls.pem -out /etc/nginx/tls.crt -subj "/C=/ST=/L=/O=/OU=/CN=/emailAddress="
# Nginx 설정 파일 복사
COPY ./conf/default.conf /etc/nginx/conf.d/default.conf
# COPY ./tools/tls/tls.crt /etc/nginx/tls.crt
# COPY ./tools/tls/tls.pem /etc/nginx/tls.pem
# 포트 노출
EXPOSE 443
# Nginx 실행
CMD ["nginx", "-g", "daemon off;"]