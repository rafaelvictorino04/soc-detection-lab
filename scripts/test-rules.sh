#!/usr/bin/env bash
#samples -> wazuh-logtest
set -euo pipefail
cd "$(dirname "$0")/.."
if [ $# -gt 0 ]; then files=("$@"); else files=($(ls tests/samples)); fi
for f in "${files[@]}"; do
  echo "=== $f"
  docker compose exec -T wazuh.manager sh -c \
    "/var/ossec/bin/wazuh-logtest < /soclab-tests/samples/$f 2>&1" \
  | awk -F"'" '/\tid: /{id=$2} /\tlevel: /{lvl=$2} /\tdescription: /{printf "  rule %-7s level %-3s %s\n", id, lvl, $2}'
done
