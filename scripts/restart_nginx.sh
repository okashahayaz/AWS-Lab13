#!/bin/bash
set -e

mkdir -p /var/www/html
chown -R nginx:nginx /var/www/html
find /var/www/html -type d -exec chmod 755 {} \;
find /var/www/html -type f -exec chmod 644 {} \;

nginx -t
systemctl enable nginx
systemctl restart nginx
