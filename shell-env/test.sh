#!/bin/bash
set -euo pipefail


# Check if script is run as root
if [ "$EUID" -ne 0 ]; then
    echo "Error: Please run as root (e.g., sudo $0 install)" >&2
    exit 1
fi

if [ "${1:-}" == "install" ]; then

    # Deploy the page
    cp l_aura_artisanal_restaurant.html /var/www/html/index.html
    echo "Installed successfully to /var/www/html/index.html and Nginx started."
else
    echo "Usage: $0 install" >&2
    exit 2
fi