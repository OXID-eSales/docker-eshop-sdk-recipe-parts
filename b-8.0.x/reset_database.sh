#!/bin/bash

# Shop 8.0 takes the database connection from source/.env.

echo -e "\033[1;37m\033[1;42mReset database\033[0m\n"

docker compose exec -T php bin/oe-console oe:database:reset --force
