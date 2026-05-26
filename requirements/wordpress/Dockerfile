FROM debian:stable

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    php-fpm php-mysql php-curl php-gd \
    php-mbstring php-xml php-zip php-redis \
    curl unzip mariadb-client \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

RUN curl -L https://wordpress.org/latest.tar.gz -o wp.tar.gz \
    && tar -xzf wp.tar.gz \
    && mv wordpress/* . \
    && rm -rf wordpress wp.tar.gz

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

RUN chown -R www-data:www-data /var/www/html

RUN find /etc/php/ -name www.conf -exec \
    sed -i \
        -e 's|^listen = .*|listen = 9000|' \
        -e 's|^;*clear_env = .*|clear_env = no|' \
        {} \;

COPY wp-config.php /usr/local/etc/wp-config.php
COPY wp-config.php /var/www/html/wp-config.php

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 9000

CMD ["/entrypoint.sh"]
