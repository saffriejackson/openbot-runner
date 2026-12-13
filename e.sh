#!/usr/bin/env bash
set -e
docker compose exec openbot openbot status
docker compose down
sudo chown -R $USER:$USER work-data
tar --exclude='*Cache*' --exclude='*chromium*' -czf s.tgz work-data
base64 s.tgz > data.txt
echo "READY"
