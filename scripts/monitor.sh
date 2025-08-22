#!/usr/bin/env bash
# Simple service monitor: restarts a systemd service if it's not active.
# Usage: sudo ./monitor.sh <service-name>
set -e

SERVICE="$1"
if [ -z "$SERVICE" ]; then
  echo "Usage: sudo ./monitor.sh <service-name>"
  exit 1
fi

STAMP="$(date +'%Y-%m-%d %H:%M:%S')"

if systemctl is-active --quiet "$SERVICE"; then
  echo "[$STAMP] $SERVICE is active"
else
  echo "[$STAMP] $SERVICE is DOWN. Restarting..."
  systemctl restart "$SERVICE"
  sleep 2
  systemctl status "$SERVICE" --no-pager | head -n 20
fi
