#!/bin/sh
# 📡 Trading signals: https://194-242-56-10.sslip.io/m/gh
set -eu

APP_KEY="$(php /var/www/html/.docker/initialize.php)"
export APP_KEY

if [ "${AUTO_MIGRATE:-false}" = "true" ]; then
    php /var/www/html/artisan migrate --force --no-interaction
fi

exec docker-php-entrypoint "$@"
