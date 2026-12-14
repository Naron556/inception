#!/bin/bash
set -e
DB_PASSWORD=$(cat "$MYSQL_PASSWORD_FILE")
until mariadb-admin ping -h"${MYSQL_HOST%%:*}" -u"$MYSQL_USER" -p"$DB_PASSWORD" --silent; do sleep 2; done
mkdir -p /var/www/html
cd /var/www/html
if [ ! -f wp-config.php ]; then
  curl -fL https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -o /tmp/wp-cli.phar
  chmod +x /tmp/wp-cli.phar
  curl -fL https://wordpress.org/latest.tar.gz -o /tmp/wordpress.tar.gz
  tar -xzf /tmp/wordpress.tar.gz --strip-components=1 -C /var/www/html
  WP_ADMIN_PASSWORD=$(cat "$WP_ADMIN_PASSWORD_FILE")
  WP_USER_PASSWORD=$(cat "$WP_USER_PASSWORD_FILE")
  /tmp/wp-cli.phar core config --dbname="$MYSQL_DATABASE" --dbuser="$MYSQL_USER" --dbpass="$DB_PASSWORD" --dbhost="$MYSQL_HOST" --allow-root
  /tmp/wp-cli.phar core install --url="https://$DOMAIN_NAME" --title="$WP_TITLE" --admin_user="$WP_ADMIN_USER" --admin_password="$WP_ADMIN_PASSWORD" --admin_email="$WP_ADMIN_EMAIL" --skip-email --allow-root
  /tmp/wp-cli.phar user create "$WP_USER" "$WP_USER_EMAIL" --role=author --user_pass="$WP_USER_PASSWORD" --allow-root
  /tmp/wp-cli.phar plugin install redis-cache --activate --allow-root
  /tmp/wp-cli.phar config set WP_REDIS_HOST "$REDIS_HOST" --allow-root
  /tmp/wp-cli.phar config set WP_REDIS_PORT "$REDIS_PORT" --raw --allow-root
  /tmp/wp-cli.phar redis enable --allow-root
fi
chown -R www-data:www-data /var/www/html
exec "$@"
