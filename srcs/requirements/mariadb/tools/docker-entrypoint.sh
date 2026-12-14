#!/bin/sh
set -e
DB_PASSWORD=$(cat "$MYSQL_PASSWORD_FILE")
ROOT_PASSWORD=$(cat "$MYSQL_ROOT_PASSWORD_FILE")
if [ ! -f /var/lib/mysql/.initialized ]; then
  rm -rf /var/lib/mysql/*
  mariadb-install-db --user=mysql --datadir=/var/lib/mysql >/dev/null
  mysqld --user=mysql --bootstrap <<SQL
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS \`$MYSQL_DATABASE\`;
CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';
GRANT ALL PRIVILEGES ON \`$MYSQL_DATABASE\`.* TO '$MYSQL_USER'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '$ROOT_PASSWORD';
FLUSH PRIVILEGES;
SQL
  touch /var/lib/mysql/.initialized
fi
exec "$@"
