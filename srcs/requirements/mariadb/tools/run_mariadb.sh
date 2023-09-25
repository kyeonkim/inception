# openrc 설정
mkdir -p /run/openrc
touch /run/openrc/softlevel
# root 사용자가 아닌 mysql 사용자도 사용할 수 있도록 권한 변경
chown -R mysql:mysql /run/mysqld
chown -R mysql:mysql /var/lib/mysql
# 기본 데이터 베이스 생성, 생성된 데이터는 /var/lib/mysql 에 저장. 이후에 나오는 명령어는 무시
mysql_install_db --user=mysql --ldata=/var/lib/mysql > /dev/null
# SQL 문을 실행하기 위해 mariadb start 
rc-status
rc-service mariadb start
# root의 패스워드 설정, 필요없는 데이터 베이스 제거, wordpress database 추가
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "USE mysql;"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "FLUSH PRIVILEGES;"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "GRANT ALL ON *.* TO 'root'@'%' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD' WITH GRANT OPTION;"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "GRANT ALL ON *.* TO 'root'@'localhost' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD' WITH GRANT OPTION;"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "SET PASSWORD FOR 'root'@'localhost'=PASSWORD('${MYSQL_ROOT_PASSWORD}');"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "DROP DATABASE IF EXISTS test;"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "FLUSH PRIVILEGES;"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "CREATE DATABASE IF NOT EXISTS $WORDPRESS_DB_NAME;"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "CREATE USER IF NOT EXISTS '$WORDPRESS_DB_USER'@'%' IDENTIFIED BY '$WORDPRESS_DB_PASSWORD';"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "GRANT ALL ON $WORDPRESS_DB_NAME.* TO '$WORDPRESS_DB_USER'@'%';"
mysql -u root -p$MYSQL_ROOT_PASSWORD -e "FLUSH PRIVILEGES;"
rc-service mariadb stop
# mariadb 실행
exec /usr/bin/mysqld --user=mysql