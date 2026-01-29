#!/bin/bash

# To add this repository please do:

if [ "$(whoami)" != "root" ]; then
    SUDO=sudo
fi

${SUDO} apt-get update
${SUDO} apt-get -y install lsb-release ca-certificates curl
${SUDO} curl -sSLo /tmp/debsuryorg-archive-keyring.deb https://packages.sury.org/debsuryorg-archive-keyring.deb
${SUDO} dpkg -i /tmp/debsuryorg-archive-keyring.deb
${SUDO} sh -c 'echo "deb [signed-by=/usr/share/keyrings/debsuryorg-archive-keyring.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list'
${SUDO} apt-get update

# install PHP/Nginx/MySQL etc
${SUDO} apt install certbot imagemagick mariadb-server nginx redis-server libwebp-dev
${SUDO} apt install php8.5-bcmath php8.5-common php8.5-curl php8.5-fpm php8.5-gd php8.5-imagick php8.5-mbstring php8.5-mysql php8.5-redis php8.5-sqlite3 php8.5-xml php8.5-zip

# init MySQL/MariaDB
${SUDO} mysql_secure_installation
