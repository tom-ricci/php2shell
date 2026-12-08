ARG PHP_IMAGE=php:8.4.20-apache-bookworm
FROM ${PHP_IMAGE}
# FROM php:8.4.20-apache-bookworm
RUN apt-get update \
    && apt-get install -y --no-install-recommends vim-tiny \
    && rm -rf /var/lib/apt/lists/*
COPY public/ /var/www/html/
COPY php-logging.ini /usr/local/etc/php/conf.d/zz-logging.ini
COPY apache-lab.conf /etc/apache2/conf-enabled/php2shell-lab.conf
