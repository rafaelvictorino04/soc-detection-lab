#!/usr/bin/env bash
for s in 01-recon.sh 02-ssh-bruteforce.sh 03-ssh-bruteforce-success.sh 04-web.sh; do
  echo "##### $s"; bash "/attacks/$s"; sleep 15
done
