FROM php:8.3-fpm

# Cài các thư viện cần thiết cho PHP extensions
RUN apt-get update && apt-get install -y \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libxml2-dev \
    libwebp-dev \
    libpng-dev \
    libzip-dev \
    libonig-dev \
    libcurl4-openssl-dev \
    libicu-dev \
    git unzip zip \
 && docker-php-ext-configure gd --with-webp --with-jpeg \
 && docker-php-ext-install -j$(nproc) gd \
 && docker-php-ext-install xml dom curl mbstring intl gettext \
 && docker-php-ext-install zip \
 && pecl bundle -d /usr/src/php/ext apcu \
 && docker-php-ext-install /usr/src/php/ext/apcu \
 && docker-php-ext-install mysqli \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

# Copy php.ini vào container
COPY php.ini ${PHP_INI_DIR}
