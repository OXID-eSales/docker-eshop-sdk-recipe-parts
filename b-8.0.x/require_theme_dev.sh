#!/bin/bash

# Shop 8.0 reads themes and the admin UI from vendor and links their assets to out/ itself,
# so the theme is cloned to source/dev-packages/ and installed as a symlinked path repository:
# vendor/oxid-esales/<package> then points to the git clone and changes are visible immediately.

# Flags possible:
# -t for theme name. Possible values: apex, twig-admin
# -b for theme repository branch

while getopts b:t: flag; do
  case "${flag}" in
  b) branch=${OPTARG} ;;
  t) theme=${OPTARG} ;;
  *) ;;
  esac
done

echo -e "\033[1;37m\033[1;42mRequire theme package (Dev installation): Theme: ${theme}, Branch: ${branch}\033[0m\n"

if [ -z ${branch+x} ] || [ -z ${theme+x} ]; then
  echo -e "\e[1;31mThe theme (-t) and theme branch (-b) are required for require_theme_dev.sh\e[0m"
  exit 1
fi

case "$theme" in
apex)
  package="oxid-esales/apex-theme"
  repository="https://github.com/OXID-eSales/apex-theme.git"
  ;;
twig-admin)
  package="oxid-esales/twig-admin-theme"
  repository="https://github.com/OXID-eSales/twig-admin-theme.git"
  ;;
*)
  echo -e "\e[1;31mUnknown theme ${theme} for require_theme_dev.sh. Possible values: apex, twig-admin\e[0m"
  exit 1
  ;;
esac

directory="dev-packages/${package#oxid-esales/}"

git clone "$repository" --branch="$branch" "source/${directory}"

docker compose exec -T \
  php composer config "repositories.${package}" \
  --json "{\"type\":\"path\", \"url\":\"./${directory}\", \"options\": {\"symlink\": true}}"
docker compose exec -T php composer require "${package}:*" --no-update
