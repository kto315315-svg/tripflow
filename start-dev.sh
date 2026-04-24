#!/bin/bash
set -e

echo "Starting TripFlow development server..."

bundle exec rails db:prepare 2>/dev/null || true

foreman start -f Procfile.dev
