#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "=== Nook: Installing dependencies ==="
bundle install --quiet

echo ""
echo "=== Nook: Setting up database ==="
ruby bin/rails db:prepare

echo ""
echo "=== Nook: Setup complete! ==="
echo "Start the server: bundle exec rails server -b 0.0.0.0 -p \${PORT:-3000}"
echo "Demo login: cenius@cenius.ai / cenius"
