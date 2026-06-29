#!/usr/bin/env bash
set -euo pipefail

IP="${1:?Usage: ./deploy.sh <deck-ip>}"
DECK_HOST="deck@${IP}"
REMOTE_DIR="homebrew/plugins/TellMe"   # match whatever "name" is in plugin.json

pnpm run build

rsync -v plugin.json package.json main.py LICENSE "${DECK_HOST}:${REMOTE_DIR}/"
rsync -v dist/index.js "${DECK_HOST}:${REMOTE_DIR}/dist/"
ssh "$DECK_HOST" "sudo systemctl restart plugin_loader.service"

echo "Deployed to ${DECK_HOST}:${REMOTE_DIR} and restarted plugin_loader"
