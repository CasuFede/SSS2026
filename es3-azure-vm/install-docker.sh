#!/usr/bin/env bash
set -euo pipefail

# Aggiornamento indici e pacchetti prerequisiti
sudo apt-get update
sudo apt-get install -y ca-certificates curl

# Aggiunta chiave GPG ufficiale di Docker
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Aggiunta repository APT ufficiale di Docker (Ubuntu)
. /etc/os-release
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  ${UBUNTU_CODENAME:-$VERSION_CODENAME} stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Installazione Docker Engine, CLI e plugin Compose
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Abilitazione uso di docker senza sudo (richiede nuovo login SSH)
sudo usermod -aG docker "$USER"

echo "Docker installato. Ricollegati via SSH ed esegui: docker run --rm hello-world"
