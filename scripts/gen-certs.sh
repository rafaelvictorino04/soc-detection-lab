#!/usr/bin/env bash
#tls certs
set -euo pipefail
cd "$(dirname "$0")/.."
[ -f config/wazuh_indexer_ssl_certs/root-ca.pem ] && { echo "certs already exist"; exit 0; }
docker compose -f generate-certs.yml run --rm generator
