#!/bin/bash
set -e

SOCKET="/run/mysqld/mysqld.sock"
DB_PASSWORD=$(cat "$DB_PASSWORD_FILE")
DB_ROOT_PASSWORD=$(cat "$DB_ROOT_PASSWORD_FILE")

mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld /var/lib/mysql

: "${DB_NAME:?DB_NAME is required}"
: "${DB_USER:?DB_USER is required}"
: "${DB_PASSWORD:?DB_PASSWORD is required}"
: "${DB_ROOT_PASSWORD:?DB_ROOT_PASSWORD is required}"

# Secure DB init (only first run)
if [ ! -d "/var/lib/mysql/mysql" ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql --skip-test-db
fi

gosu mysql mariadbd --datadir=/var/lib/mysql --socket="$SOCKET" --skip-networking &
pid="$!"

until mysqladmin --socket="$SOCKET" ping --silent; do
    sleep 1
done

if mysql --socket="$SOCKET" -uroot -e "SELECT 1" >/dev/null 2>&1; then
    mysql --socket="$SOCKET" -uroot <<-SQL
        ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
        CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;
        CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
        ALTER USER '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
        GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'%';
        FLUSH PRIVILEGES;
SQL
else
    mysql --socket="$SOCKET" -uroot -p"${DB_ROOT_PASSWORD}" <<-SQL
        CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;
        CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
        ALTER USER '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
        GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'%';
        FLUSH PRIVILEGES;
SQL
fi

mysqladmin --socket="$SOCKET" -uroot -p"${DB_ROOT_PASSWORD}" shutdown
wait "$pid"

exec gosu mysql mariadbd --bind-address=0.0.0.0
