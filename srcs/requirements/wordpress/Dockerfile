FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y php8.2-fpm php8.2-mysql php8.2-cli curl mariadb-client less redis-server php8.2-redis && rm -rf /var/lib/apt/lists/*
COPY tools/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf
RUN chmod +x /usr/local/bin/docker-entrypoint.sh && mkdir -p /run/php /var/www/html
EXPOSE 9000
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["php-fpm8.2", "-F"]
