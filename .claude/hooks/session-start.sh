#!/bin/bash
set -euo pipefail

# Only run in remote Claude Code environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel)}"

echo "Installing Python dependencies..."
pip install -r requirements.txt --quiet

echo "Installing Node.js dependencies..."
npm install --silent

echo "Session setup complete."
