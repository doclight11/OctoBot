#!/bin/bash

# Railway-specific entrypoint for OctoBot
# This script handles Railway's PORT environment variable and skips cloudflare tunnel

# Exit immediately if a command exits with a non-zero status
set -e

echo "Starting OctoBot on Railway..."

# Save OctoBot config from environment variable if provided
if [[ -n "${OCTOBOT_CONFIG}" ]]; then
  echo "Loading configuration from OCTOBOT_CONFIG environment variable..."
  mkdir -p /octobot/user
  echo "$OCTOBOT_CONFIG" | tee /octobot/user/config.json >/dev/null
fi

# Railway provides PORT environment variable
# OctoBot web interface default port is 5001
# We need to set WEB_PORT for OctoBot to use Railway's assigned port
if [[ -n "${PORT}" ]]; then
  echo "Railway PORT detected: ${PORT}"
  export WEB_PORT="${PORT}"
  export OCTOBOT_WEB_PORT="${PORT}"
fi

# Create necessary directories if they don't exist
mkdir -p /octobot/backtesting
mkdir -p /octobot/logs
mkdir -p /octobot/tentacles
mkdir -p /octobot/user

# Disable set -e to allow OctoBot to handle its own errors
set +e

# Start OctoBot
echo "Launching OctoBot..."
exec ./OctoBot "$@"
