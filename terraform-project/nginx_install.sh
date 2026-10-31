#!/bin/bash

apt-get update -y
DEBIAN_FRONTEND=noninteractive apt-get install -y nginx

echo "<h1>Welcome to Nginx on DEV SERVER</h1>" > /var/www/html/index.html

nginx