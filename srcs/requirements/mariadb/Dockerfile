# Alpine 베이스 이미지 사용
FROM alpine:3.17

USER root

# 패키지 업데이트 및 MariaDB 설치
# RUN apk --update add mariadb
RUN apk add --no-cache mariadb mariadb-client openrc
# MariaDB 설정 파일 복사
COPY ./conf/my.cnf /etc/mysql/my.cnf

RUN mkdir -p /var/run/mysqld
# 데이터베이스 초기화 스크립트 복사 (옵션)
# COPY ./tools/init.sql /var/run/mysqld
COPY ./tools/run_mariadb.sh /var/run/mysqld/
RUN chmod +x /var/run/mysqld/run_mariadb.sh
# 컨테이너가 시작될 때 MariaDB 서버 실행
CMD ["sh", "/var/run/mysqld/run_mariadb.sh"]
# 포트 노출
EXPOSE 3306