#!/usr/bin/env bash
#recon
source /attacks/00-config.sh
set -x
#icmp, not arp
nmap -sn -PE --send-ip "$NET"
nmap -sS -T4 --top-ports 1000 "$VICTIM"
nmap -sV -sC -p 22,80 "$VICTIM"
