#!/bin/bash

email=${ADMIN_EMAIL:-noreply@oxid-esales.com}
password=${ADMIN_PASSWORD:-admin}

docker compose exec -T php bin/oe-console oe:admin:create-user "$email" "$password"

echo -e "\033[1;37m\033[1;42mCreate admin: Admin login: ${email} Password: ${password}\033[0m\n"
