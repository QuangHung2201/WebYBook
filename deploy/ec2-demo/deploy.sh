#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f .env ]; then
  echo "Missing .env. Run: cp .env.example .env && nano .env"
  exit 1
fi

# Fill __PUBLIC_IP__ automatically on first run.
if grep -q '__PUBLIC_IP__' .env; then
  PUBLIC_IP=$(curl -fsS http://checkip.amazonaws.com | tr -d '\n')
  sed -i "s|__PUBLIC_IP__|$PUBLIC_IP|g" .env
  echo "Filled __PUBLIC_IP__ with $PUBLIC_IP"
fi

# Optional: start with a fresh demo database.
if [ "${1:-}" = "--reset" ]; then
  echo "Removing old demo containers (data in tmpfs is discarded)..."
  docker compose down --remove-orphans || true
fi

docker compose pull
docker compose up -d --remove-orphans
docker compose ps

echo
echo "Demo URL: http://$(grep '^EC2_PUBLIC_IP=' .env | cut -d= -f2)"
echo "Reset data: ./deploy.sh --reset"
