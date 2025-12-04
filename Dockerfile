FROM php:8.4-fpm-alpine

# -------------------------------------
# Install PHP extensions
# -------------------------------------
RUN apk add --no-cache \
        bash \
        git \
        unzip \
        libzip-dev \
        oniguruma-dev \
        openssl-dev \
        autoconf \
        make \
        gcc \
        g++ \
        postgresql-dev \
        linux-headers \
    && docker-php-ext-install pdo pdo_mysql zip mbstring sockets pdo_pgsql
    
# -------------------------------------
# Install Composer
# -------------------------------------
COPY --from=composer:2.7 /usr/bin/composer /usr/bin/composer

# -------------------------------------
# Declare UID/GID args (IMPORTANT!)
# -------------------------------------
ARG UID=1000
ARG GID=1000

# -------------------------------------
# Create user that matches host UID/GID
# -------------------------------------
RUN addgroup -g ${GID} devgroup \
    && adduser -D -G devgroup -u ${UID} devuser

# -------------------------------------
# Switch to the new non-root user
# -------------------------------------
USER devuser

WORKDIR /var/www
