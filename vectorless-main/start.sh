#!/bin/sh
set -euo pipefail

mkdir -p .data/uploads

echo "Running database migrations..."
pnpm db:migrate

echo "Starting Next.js server..."
exec pnpm start

