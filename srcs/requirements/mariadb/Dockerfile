FROM mariadb:10

# # Debian 베이스 이미지 사용
# FROM debian:bullseye

# # 패키지 업데이트 및 MariaDB 설치
# RUN apt-get update && apt-get install -y mariadb-server mariadb-client

# # MariaDB 설정 파일 복사
# COPY ./conf/my.cnf /etc/mysql/my.cnf
# RUN mkdir -p /var/lib/mysql /var/run/mysqld; \
#     chown -R mysql:mysql /var/lib/mysql /var/run/mysqld; \
#     chmod 777 /var/run/mysqld;

# # 데이터베이스 초기화 스크립트 복사 (옵션)
# # COPY init.sql /docker-entrypoint-initdb.d/

# # 포트 노출
# EXPOSE 3306

# # 컨테이너가 시작될 때 MariaDB 서버 실행
# CMD ["mariadbd"]