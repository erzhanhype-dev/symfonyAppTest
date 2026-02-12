#!/bin/sh
set -e

# Если папки vendor нет, ставим зависимости
if [ ! -d "vendor" ]; then
    echo "Vendor folder is missing. Installing dependencies..."
    composer install --prefer-dist --no-progress --no-interaction
fi

# Если папки var нет (кеш), создаем и даем права
if [ ! -d "var" ]; then
    mkdir -p var
    chmod -R 777 var
fi

# Первый запуск команды, переданной в Dockerfile (обычно запуск сервера)
exec "$@"