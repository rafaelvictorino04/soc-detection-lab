#!/usr/bin/env bash
#usage: [level] [all]
set -euo pipefail
cd "$(dirname "$0")/.."
LEVEL="${1:-6}"
FROM="-n 0"; [ "${2:-}" = "all" ] && FROM="-n +1"
docker compose exec -T wazuh.manager sh -c \
  "tail $FROM -F /var/ossec/logs/alerts/alerts.json | python3 -u /soclab-scripts/filter_alerts.py $LEVEL"
