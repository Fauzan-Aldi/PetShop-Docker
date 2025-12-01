# Base image PHP + Apache
FROM php:7.4-apache

# Install extension MySQLi dan PDO MySQL untuk CI3
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Enable mod_rewrite untuk CodeIgniter 3
RUN a2enmod rewrite

# Copy semua file project ke container
COPY . /var/www/html/

# Set working directory
WORKDIR /var/www/html/

# Set permission untuk Apache
RUN chown -R www-data:www-data /var/www/html

# Expose port 80
EXPOSE 80
