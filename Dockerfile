FROM php:8.2-fpm

# Instalar dependencias y extensiones de PostgreSQL
RUN apt-get update && \
    apt-get install -y libpq-dev && \
    docker-php-ext-install pdo pdo_pgsql pgsql

# Copiar el proyecto
COPY . /var/www/html
WORKDIR /var/www/html

# Instalar composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
RUN composer install

# Permisos
RUN chown -R www-data:www-data /var/www/html/storage