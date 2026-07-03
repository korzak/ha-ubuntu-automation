#!/bin/bash
set -e

echo "🔄 Обновление пакетов..."
sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg lsb-release git

echo "🔑 Добавление ключа Docker..."
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo "📦 Добавление репозитория Docker..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "⚙️ Установка Docker..."
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "👤 Добавление пользователя $USER в группу docker..."
sudo usermod -aG docker $USER

echo "✅ Docker установлен! Пожалуйста, перезайдите в систему (или выполните 'newgrp docker') и запустите ./deploy.sh"
