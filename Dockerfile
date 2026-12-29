FROM php:8.4-fpm-alpine@sha256:d17ceb771c11fd5d5afa8c5a520224a0dc21fa9ed86800e5d7d0b5dd53305a8f AS php
COPY rand.php /var/www/html/

FROM nginx:1.28-alpine@sha256:a8b39bd9cf0f83869a2162827a0caf6137ddf759d50a171451b335cecc87d236 AS web-server
COPY admingiwa.tech /etc/nginx/conf.d/default.conf
COPY index.html rand.php /var/www/html/
