#!/usr/bin/env bash
set -e
curl -fsSLO https://raw.githubusercontent.com/nightly-labs/openbot/main/docker/compose.yaml
curl -fsSLO https://raw.githubusercontent.com/nightly-labs/openbot/main/docker/seccomp.json
sed -i 's|openbot-data:/data|./work-data:/data|g' compose.yaml
sed -i '/^volumes:/,$d' compose.yaml
mkdir -p work-data
sudo chown -R 1000:1000 work-data
docker compose up -d
docker compose exec openbot openbot login --name "GitHub Runner"
