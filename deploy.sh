#!/bin/bash
set -e

echo "🚀 Получение последних изменений из GitHub..."
git pull origin main

echo "📥 Скачивание свежих образов..."
docker compose pull

echo "🏗 Запуск/Перезапуск контейнеров..."
docker compose up -d

echo "✅ Home Assistant запущен! Откройте http://<IP-адрес-сервера>:8123"
