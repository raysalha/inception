#!/bin/bash
set -e

echo "Waiting for MariaDB..."

sleep 2
DB_PASSWORD=$(cat "$DB_PASSWORD_FILE")
until mysql -h"$DB_HOST" -u"$DB_USER" -p"$DB_PASSWORD" "$DB_NAME" -e "SELECT 1;" >/dev/null 2>&1; do
    echo "Still waiting ..."
    sleep 2
done

PHP_FPM_BIN=$(find /usr/sbin -name "php-fpm*" | head -n1)

if [ -z "$PHP_FPM_BIN" ]; then
    echo "php-fpm binary not found"
    exit 1
fi

cp /usr/local/etc/wp-config.php /var/www/html/wp-config.php
chown www-data:www-data /var/www/html/wp-config.php

if ! wp core is-installed --allow-root; then
    echo "Installing WordPress..."
    WP_ADMIN_PASSWORD=$(cat "$WP_ADMIN_PASSWORD_FILE")
    wp core install \
        --allow-root \
        --url="${WP_URL}" \
        --title="${WP_TITLE}" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}"

    echo "Creating additional user..."
    WP_USER_PASSWORD=$(cat "$WP_USER_PASSWORD_FILE")
    wp user create \
        "${WP_USER}" \
        "${WP_USER_EMAIL}" \
        --role=editor \
        --user_pass="${WP_USER_PASSWORD}" \
        --allow-root

    echo "Installing Redis plugin..."
    wp plugin install redis-cache --activate --allow-root
    wp redis enable --allow-root

    echo "WordPress setup complete."
fi


echo "Starting $PHP_FPM_BIN"

exec "$PHP_FPM_BIN" -F
