#!/bin/bash
set -e

# Remove a potentially pre-existing server.pid for Rails
rm -f /app/tmp/pids/server.pid

# Create and migrate database if it doesn't exist
if [[ $RAILS_ENV == "production" ]]; then
  bundle exec rails db:exists && bundle exec rails db:migrate || bundle exec rails db:setup
fi

# Then exec the container's main process (what's set as CMD in the Dockerfile)
exec "$@"
