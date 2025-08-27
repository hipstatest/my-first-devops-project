#!/bin/sh

# Запускаємо PHP-FPM у фоновому режимі
php-fpm &

# Запускаємо Nginx у головному процесі
nginx -g 'daemon off;'
