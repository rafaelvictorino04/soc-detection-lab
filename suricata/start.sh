#!/bin/bash
#update rules, start suricata
set -u
RULES_DIR=/var/lib/suricata/rules
LOCAL=/soclab/rules/local.rules
mkdir -p "$RULES_DIR"

if [ "${SURICATA_OFFLINE:-0}" != "1" ] && suricata-update --no-reload --local "$LOCAL"; then
    echo "[soclab] rules updated"
else
    echo "[soclab] offline, using local.rules only"
    cp "$LOCAL" "$RULES_DIR/suricata.rules"
fi

#home_net = victim, -k none = skip checksums
exec /docker-entrypoint.sh -i eth0 -k none --set 'vars.address-groups.HOME_NET=[172.28.0.10]'
