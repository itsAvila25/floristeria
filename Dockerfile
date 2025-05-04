FROM laravelsail/php82-composer:latest

RUN apt-get update && apt-get install -y libpq-dev && docker-php-ext-install pdo pdo_pgsql

COPY . /var/www/html
RUN composer install

CMD ["php", "artisan", "serve", "--host=0.0.0.0"]