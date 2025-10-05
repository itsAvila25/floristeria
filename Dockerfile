# Etapa de construcción
FROM composer:2 as builder
WORKDIR /app
COPY composer.json composer.lock ./
RUN composer install --ignore-platform-reqs --no-dev --prefer-dist --optimize-autoloader --no-interaction --no-scripts

# Etapa de producción
FROM php:8.1-fpm

# Instalar Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

RUN apt-get update && \
    apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    libpq-dev \
    postgresql-client \
    zip \
    unzip \
    git \
    curl \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd pdo pdo_pgsql zip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copiar dependencias de composer
COPY --from=builder /app/vendor ./vendor

# Copiar código de la aplicación
COPY . .

# Configurar permisos
RUN chown -R www-data:www-data /app \
    && chmod -R 755 /app/storage \
    && chmod -R 755 /app/bootstrap/cache

# Ejecutar scripts de composer
RUN composer run-script post-autoload-dump --no-interaction

EXPOSE 8000

# Comando de inicio con migraciones y seeders
CMD ["sh", "-c", "echo 'APP_KEY=' > .env && echo 'DB_CONNECTION=pgsql' >> .env && echo 'DB_HOST=aws-1-us-east-2.pooler.supabase.com' >> .env && echo 'DB_PORT=5432' >> .env && echo 'DB_DATABASE=postgres' >> .env && echo 'DB_USERNAME=postgres.xcgryuijldgdctiznfrm' >> .env && echo 'DB_PASSWORD=floristería123' >> .env && php artisan key:generate --no-interaction && php artisan migrate --force && php artisan db:seed --force && php artisan serve --host=0.0.0.0 --port=8000"]"# Updated for Session Pooler" 
