FROM alpine:3.20
RUN apk add --no-cache php83 php83-session php83-pdo_mysql php83-openssl ca-certificates curl
RUN mkdir -p /var/www/html && curl -fL https://www.adminer.org/latest.php -o /var/www/html/index.php
EXPOSE 8080
CMD ["php83", "-S", "0.0.0.0:8080", "-t", "/var/www/html"]
