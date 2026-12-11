# syntax=docker/dockerfile:1

# Sistema de Avaliação — Introdução à Enfermagem (EN_430)
# PHP 8.6 + Apache (mod_rewrite/.htaccess) + SQLite via PDO
#
# Contexto de build: a RAIZ do repositório.
#   docker build -t en430 .
FROM php:8.6-apache

# mbstring não vem compilado na imagem oficial 8.6 (exigido pelo composer/PHPUnit).
# Depois da compilação:
#   - remove o toolchain que a imagem oficial mantém ($PHPIZE_DEPS: gcc, g++, make,
#     autoconf...) e os cabeçalhos de C (libc6-dev vem marcado como manual na base, por isso
#     é nomeado explicitamente) e o libonig-dev; isso elimina linux-libc-dev, que concentrava
#     as CVEs HIGH/CRITICAL apontadas pelo Trivy e não tem uso em runtime;
#   - mantém libonig5 (biblioteca de runtime do mbstring) marcada como manual;
#   - aplica as atualizações de segurança da base Debian (OpenSSL, zstd etc.).
RUN set -eux \
    && apt-get update \
    && apt-get install -y --no-install-recommends libonig-dev \
    && docker-php-ext-install mbstring \
    && apt-mark manual libonig5 \
    && apt-get purge -y --auto-remove \
        -o APT::AutoRemove::RecommendsImportant=false \
        libonig-dev $PHPIZE_DEPS \
        libc6-dev libcrypt-dev libc-dev-bin rpcsvc-proto linux-libc-dev \
    && apt-get upgrade -y --no-install-recommends \
    && php -m | grep -qx mbstring \
    && rm -rf /var/lib/apt/lists/*

# Módulos do Apache necessários para o .htaccess do front controller
RUN a2enmod rewrite headers expires deflate

# AllowOverride All para que o .htaccess (roteamento, headers, cache) tenha efeito
# Endurecimento: sem versão/SO no header Server, sem assinatura em páginas de erro
RUN printf '%s\n' \
    'ServerTokens Prod' \
    'ServerSignature Off' \
    'TraceEnable Off' \
    '<Directory /var/www/html>' \
    '    Options -Indexes +FollowSymLinks' \
    '    AllowOverride All' \
    '    Require all granted' \
    '</Directory>' \
    > /etc/apache2/conf-available/en430.conf \
    && a2enconf en430

# Hardening do PHP (expose_php, display_errors, sessão, upload_progress)
COPY sistema_avaliacao/php/docker/php-security.ini /usr/local/etc/php/conf.d/zz-en430-security.ini

# O security.conf do Debian é carregado depois do nosso conf e reativaria
# ServerTokens OS / ServerSignature On — ajustar na origem.
RUN sed -i 's/^ServerTokens OS/ServerTokens Prod/; s/^ServerSignature On/ServerSignature Off/' \
    /etc/apache2/conf-available/security.conf

WORKDIR /var/www/html

# Aplicação PHP (front controller, views, assets)
COPY sistema_avaliacao/php/ /var/www/html/

# Materiais de estudo servidos em /materiais/ (HTML + PDF)
COPY materiais/ /var/www/html/materiais/

# Política de Privacidade exibida em /politica-de-privacidade
# (o .htaccess bloqueia .md; o arquivo é lido pelo PHP, não servido diretamente)
COPY docs/juridico/POLITICA_DE_PRIVACIDADE.md /var/www/html/politica.md

# SQLite persistente (montado como volume do Coolify em /data)
ENV APP_DB_PATH=/data/avaliacao.db
RUN mkdir -p /data /var/www/html/backups \
    && chown -R www-data:www-data /data /var/www/html

COPY sistema_avaliacao/php/docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod 0755 /usr/local/bin/entrypoint.sh

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD php -r '$r = @file_get_contents("http://127.0.0.1/index.php"); exit($r === false ? 1 : 0);'

ENTRYPOINT ["entrypoint.sh"]
CMD ["apache2-foreground"]
