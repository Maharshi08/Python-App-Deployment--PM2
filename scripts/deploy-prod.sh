#!/bin/bash
set -e

echo "Starting Production Deployment"

PORT=8000
APP_DIR="$(cd "$(dirname "$0")/.." && pwd)"

cd "$APP_DIR"
source venv/bin/activate

echo "Freeing port $PORT..."
fuser -k $PORT/tcp 2>/dev/null || true

echo "Installing dependencies..."
pip install -r requirements.txt || true

echo "Restarting PM2..."
pm2 stop flask-app 2>/dev/null || true
pm2 delete flask-app 2>/dev/null || true
pm2 start ecosystem.config.js --env production
pm2 save

echo "Waiting for app..."
sleep 5

STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:$PORT)

if [ "$STATUS" -eq 200 ]; then
  echo "Production running (HTTP $STATUS)"
else
  echo "Production failed (HTTP $STATUS)"
  pm2 logs flask-app --lines 20
  exit 1
fi
