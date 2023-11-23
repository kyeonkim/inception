# 베이스 이미지를 Alpine Linux 3.17로 선택
FROM alpine:3.17
# 패키지 업데이트 및 MariaDB 설치
RUN apk add --no-cache mariadb mariadb-client openrc dumb-init
# openrc 설정
RUN mkdir -p /run/openrc && touch /run/openrc/softlevel
# MariaDB 설정 파일 복사
COPY ./conf/mariadb-server.cnf /etc/my.cnf.d/
# root 사용자가 아닌 mysql 사용자도 사용할 수 있도록 권한 변경
RUN mkdir -p /var/run/mysqld
RUN chown -R mysql:mysql /run/mysqld && chown -R mysql:mysql /var/lib/mysql
# 기본 데이터 베이스 생성, 생성된 데이터는 /var/lib/mysql 에 저장. 이후에 나오는 명령어는 무시
RUN mysql_install_db --user=mysql --ldata=/var/lib/mysql > /dev/null
# 필요한 환경변수를 가져옴
ARG WORDPRESS_DB_NAME WORDPRESS_DB_USER WORDPRESS_DB_PASSWORD WORDPRESS_DB_HOST
# 데이터베이스 생성
COPY ./tools/create_database.sh /var/run/mysqld/
RUN chmod +x /var/run/mysqld/create_database.sh
RUN sh /var/run/mysqld/create_database.sh
# health check
HEALTHCHECK --interval=10s --timeout=60s --retries=5 CMD mysqladmin ping -h localhost
# 노출한 포트를 표시
EXPOSE 3306
# shell script 실행 중에도 signal 을 받을 수 있도록 dump-init 을 이용
ENTRYPOINT ["/usr/bin/dumb-init", "--"]
# mariadb 실행
CMD ["/usr/bin/mysqld", "--user=mysql"]