FROM php:8.3-cli

RUN apt-get update && apt-get install -y git unzip libzip-dev libpng-dev libjpeg-dev libfreetype6-dev \
 && docker-php-ext-configure gd --with-freetype --with-jpeg \
 && docker-php-ext-install pdo_mysql gd zip \
 && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app
COPY . .

RUN rm -rf vendor bootstrap/cache/*.php \
 && composer install --no-interaction --optimize-autoloader --no-scripts \
 && mkdir -p storage/framework/sessions storage/framework/views storage/framework/cache storage/logs bootstrap/cache \
 && chmod -R 777 storage bootstrap/cache

CMD php artisan migrate --force; \
    COUNT=$(php artisan tinker --execute='echo \App\Models\User::count();' 2>/dev/null | tail -n1); \
    echo "Users in database: $COUNT"; \
    if [ "$COUNT" = "0" ] || [ -z "$COUNT" ]; then php artisan migrate:fresh --seed --force; fi; \
    php -S 0.0.0.0:${PORT:-8080} -t public server.php
