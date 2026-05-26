FROM debian:stable

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    apache2 \
    && rm -rf /var/lib/apt/lists/*

# Enable useful modules (optional but standard)
# RUN a2enmod headers rewrite

# Replace default site config
# COPY 000-default.conf /etc/apache2/sites-available/000-default.conf

# Static content
WORKDIR /var/www/html
COPY ./html /var/www/html

EXPOSE 80

CMD ["apachectl", "-D", "FOREGROUND"]