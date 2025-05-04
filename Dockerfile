# Etapa de construcción
FROM composer:2 as builder
WORKDIR /app
COPY . .
RUN composer install --ignore-platform-reqs --no-dev --prefer-dist --optimize-autoloader --no-interaction

# Etapa de producción
FROM php:8.2-fpm
RUN apt-get update && \
    apt-get install -y libpng-dev libjpeg-dev libfreetype6-dev && \
    docker-php-ext-configure gd --with-freetype --with-jpeg && \
    docker-php-ext-install gd pdo pdo_mysql && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=builder /app .

# Configuración adicional que puedas necesitar
COPY .env.production .env
RUN php artisan key:generate && \
    php artisan config:cache && \
    php artisan route:cache && \
    php artisan view:cache

EXPOSE 8000
CMD ["php", "artisan", "serve", "--host=0..0.0", "--port=8000"]