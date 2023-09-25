# 베이스 이미지를 Alpine Linux 3.17로 선택
FROM alpine:3.17
# 패키지 업데이트 및 MariaDB 설치
RUN apk add --no-cache mariadb mariadb-client openrc
# MariaDB 설정 파일 복사
COPY ./conf/mariadb-server.cnf /etc/my.cnf.d/
# 데이터베이스 설정 및 실행 파일 복사
RUN mkdir -p /var/run/mysqld
COPY ./tools/run_mariadb.sh /var/run/mysqld/
RUN chmod +x /var/run/mysqld/run_mariadb.sh
# 포트 노출
EXPOSE 3306
# 컨테이너가 시작될 때 MariaDB 서버 실행
CMD ["sh", "/var/run/mysqld/run_mariadb.sh"]