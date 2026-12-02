FROM php:8.2-apache

# Extensión para conectar PHP con MySQL
RUN docker-php-ext-install mysqli

# Copiar el proyecto
COPY . /var/www/html/
RUN chown -R www-data:www-data /var/www/html

# Railway asigna el puerto en la variable PORT: Apache debe escuchar ahí
CMD ["sh", "-c", "sed -i \"s/Listen 80/Listen ${PORT:-80}/\" /etc/apache2/ports.conf && sed -i \"s/<VirtualHost \\*:80>/<VirtualHost *:${PORT:-80}>/\" /etc/apache2/sites-available/000-default.conf && apache2-foreground"]
