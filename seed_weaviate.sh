#!/usr/bin/env bash
set -euo pipefail

WEAVIATE_URL="${WEAVIATE_URL:-http://localhost:8080}"

echo "Seeding Weaviate..."

if docker compose ps api >/dev/null 2>&1; then
    docker compose exec -T \
        -e WEAVIATE_URL="$WEAVIATE_URL" \
        api \
        python /app/api/seed_weaviate.py
else
    export WEAVIATE_URL
    python api/seed_weaviate.py
fi

echo "Done."