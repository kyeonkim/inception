# root 사용자가 아닌 mysql 사용자가 사용할 수 있도록 권한 변경
chown -R mysql:mysql /run/mysqld
chown -R mysql:mysql /var/lib/mysql
# 기본 데이터 베이스 생성, 생성된 데이터는 /var/lib/mysql 에 저장. 이후에 나오는 명령어는 무시
mysql_install_db --user=mysql --ldata=/var/lib/mysql > /dev/null
# mysql 환경 변수 설정 (해당 변수가 없을 경우 "" 으로 설정) 
# MYSQL_ROOT_PASSWORD=${MYSQL_ROOT_PASSWORD:-""}
# MYSQL_DATABASE=${MYSQL_DATABASE:-""}
# MYSQL_USER=${MYSQL_USER:-""}
# MYSQL_PASSWORD=${MYSQL_PASSWORD:-""}
# root의 패스워드 설정, 필요없는 데이터 베이스 제거, wordpress database 추가. EOF 가 나오면 종료
rc-service mariadb start

mysql -u root -e "USE mysql;"
mysql -u root -e "FLUSH PRIVILEGES;"
mysql -u root -e "GRANT ALL ON *.* TO 'root'@'%' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD' WITH GRANT OPTION;"
mysql -u root -e "GRANT ALL ON *.* TO 'root'@'localhost' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD' WITH GRANT OPTION;"
mysql -u root -e "SET PASSWORD FOR 'root'@'localhost'=PASSWORD('${MYSQL_ROOT_PASSWORD}');"
mysql -u root -e "DROP DATABASE IF EXISTS test;"
mysql -u root -e "FLUSH PRIVILEGES;"
mysql -u root -e "CREATE DATABASE IF NOT EXISTS $WORDPRESS_DB_NAME;"
mysql -u root -e "CREATE USER IF NOT EXISTS '$WORDPRESS_DB_USER'@'%' IDENTIFIED BY '$WORDPRESS_DB_PASSWORD';"
mysql -u root -e "GRANT ALL ON $WORDPRESS_DB_NAME.* TO '$WORDPRESS_DB_USER'@'%';"
mysql -u root -e "FLUSH PRIVILEGES;"

rc-service mariadb stop
# mysql -u root << EOF
# USE mysql;
# FLUSH PRIVILEGES;
# GRANT ALL ON *.* TO 'root'@'%' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD' WITH GRANT OPTION;
# GRANT ALL ON *.* TO 'root'@'localhost' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD' WITH GRANT OPTION;
# SET PASSWORD FOR 'root'@'localhost'=PASSWORD('${MYSQL_ROOT_PASSWORD}');
# DROP DATABASE IF EXISTS test ;
# FLUSH PRIVILEGES;
# CREATE DATABASE '$WORDPRESS_DB_NAME';
# CREATE USER '$WORDPRESS_DB_USER'@'%' IDENTIFIED BY '$WORDPRESS_DB_PASSWORD';
# GRANT ALL ON '$WORDPRESS_DB_NAME'.* TO '$WORDPRESS_DB_USER'@'%' ;
# FLUSH PRIVILEGES;
# EOF
# mariadb 실행
exec /usr/bin/mysqld --user=mysql