FROM php:7.4-fpm-alpine

RUN apk add --no-cache nginx

COPY nginx.conf /etc/nginx/nginx.conf
COPY . /var/www/html

WORKDIR /var/www/html

RUN chown -R www-data:www-data /var/www/html

COPY start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh

CMD ["/usr/local/bin/start.sh"]
