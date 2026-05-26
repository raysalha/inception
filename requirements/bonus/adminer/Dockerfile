FROM debian:stable

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    php php-fpm php-mysql wget ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

RUN wget https://www.adminer.org/latest.php -O index.php

# PHP-FPM config
RUN sed -i 's|listen = .*|listen = 9000|' /etc/php/*/fpm/pool.d/www.conf \
 && sed -i 's|;daemonize = yes|daemonize = no|' /etc/php/*/fpm/php-fpm.conf

EXPOSE 9000

CMD ["sh", "-c", "PHP_FPM=$(ls /usr/sbin/php-fpm* 2>/dev/null | head -n1); exec $PHP_FPM -F"]
