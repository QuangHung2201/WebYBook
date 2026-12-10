#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f .env ]; then
  echo "Missing .env. Run: cp .env.example .env && nano .env"
  exit 1
fi

# Fill __PUBLIC_IP__ automatically the first time if it is still a placeholder.
if grep -q '__PUBLIC_IP__' .env; then
  PUBLIC_IP=$(curl -fsS http://checkip.amazonaws.com | tr -d '\n')
  sed -i "s|__PUBLIC_IP__|$PUBLIC_IP|g" .env
  echo "Filled __PUBLIC_IP__ with $PUBLIC_IP"
fi

docker compose pull
docker compose up -d --remove-orphans
docker compose ps
