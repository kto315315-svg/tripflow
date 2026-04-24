#!/bin/bash
set -e

BRANCH=${1:-main}

echo "Switching to branch: $BRANCH"

git stash
git checkout "$BRANCH"
git pull origin "$BRANCH" 2>/dev/null || true

bundle install --quiet
bin/rails db:migrate

echo "Switched to $BRANCH successfully."
