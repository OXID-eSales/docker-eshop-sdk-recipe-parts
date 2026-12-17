#!/bin/bash

# Shop 8.0 takes the database connection and shop URL from source/.env,
# so oe:setup:shop has no database or directory options any more.
# oe:setup:shop creates the database and runs the migrations itself, no reset is needed.

# Flags possible:
# -n|--no-demodata to skip the demodata installation
# SHOP_LANGUAGE environment variable sets the setup language (shop default: en)

DEMODATA=1

while test $# -gt 0; do
  case "$1" in
  -n|--no-demodata) DEMODATA=0 ;;
  esac
  shift
done

echo -e "\033[1;37m\033[1;42mSetup shop\033[0m\n"

docker compose exec -T php mkdir -p "${COMPILE_DIRECTORY:-/var/www/var/cache}"

docker compose exec -T php bin/oe-console oe:setup:shop ${SHOP_LANGUAGE:+--language="$SHOP_LANGUAGE"}

if [[ $DEMODATA -eq 1 ]]; then
  docker compose exec -T php bin/oe-console oe:setup:demodata
fi
