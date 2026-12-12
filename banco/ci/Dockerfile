# Imagem de CI do banco: PHP 8.6 com pdo_pgsql (procedimento verificado em banco/README.md).
FROM php:8.6-cli
RUN apt-get update && apt-get install -y --no-install-recommends libpq-dev \
    && docker-php-ext-install pdo_pgsql \
    && apt-mark manual libpq5 \
    && apt-get purge -y --auto-remove libpq-dev && rm -rf /var/lib/apt/lists/*
