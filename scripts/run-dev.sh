#!/bin/bash
set -e

echo "Starting Flask Development Server"

PORT=5010
APP_DIR="$(cd "$(dirname "$0")/.." && pwd)"

cd "$APP_DIR"
source venv/bin/activate

echo "Freeing port $PORT..."
fuser -k $PORT/tcp 2>/dev/null || true

echo "Starting Flask on port $PORT..."
flask --app app run --host=0.0.0.0 --port=$PORT --debug
