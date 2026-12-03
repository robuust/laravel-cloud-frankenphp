ARG BASE_VARIANT=runtime

FROM node:26-bookworm-slim AS node

FROM dunglas/frankenphp:1-php8.5-bookworm AS runtime

LABEL org.opencontainers.image.source="https://github.com/robuust/laravel-cloud-frankenphp"

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/npm

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/* \
    && install-php-extensions bcmath exif gd imagick intl pcntl pdo_pgsql redis zip \
    && ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
    && ln -s /usr/local/lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx \
    && npm install --global corepack \
    && corepack enable \
    && printf '%s\n' 'upload_max_filesize=16M' 'post_max_size=16M' 'memory_limit=512M' > "$PHP_INI_DIR/conf.d/local.ini"

ENV COMPOSER_ALLOW_SUPERUSER=1 \
    PATH=/app/user/vendor/bin:$PATH

WORKDIR /app/user

HEALTHCHECK NONE

RUN apt-get update \
    && apt-get install -y --no-install-recommends chromium chromium-driver postgresql-client \
    && rm -rf /var/lib/apt/lists/*

FROM runtime AS test-runtime

FROM ${BASE_VARIANT} AS base

ONBUILD COPY . .
ONBUILD RUN composer install --no-interaction --no-progress --prefer-dist \
    && yarn install --immutable
