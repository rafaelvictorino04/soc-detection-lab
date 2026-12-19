# SOC lab

Small detection lab in Docker: an attacker runs recon, SSH brute force and web attacks against a victim. Suricata watches the victim's traffic, a Wazuh agent ships its logs, and Wazuh correlates everything into alerts.

```
attacker (172.28.0.66) ──▶ victim (172.28.0.10, sshd + nginx)
                              ├─ suricata     (sniffs eth0 → eve.json)
                              └─ wazuh.agent  (auth.log, access.log, eve.json)
                                      │
                    wazuh.manager ──▶ wazuh.indexer ──▶ wazuh.dashboard :8443
```

Wazuh 4.14.11, Suricata 8.0, Ubuntu 24.04.

## Run

Needs ~8 GB RAM and `vm.max_map_count >= 262144` (for the indexer).

```
./scripts/gen-certs.sh
docker compose up -d --build
docker compose exec wazuh.manager /var/ossec/bin/agent_control -l   # "victim" should be Active

./scripts/watch-alerts.sh                                # terminal 1
docker compose exec attacker bash /attacks/run-all.sh    # terminal 2
```

Dashboard: https://localhost:8443 (admin / SecretPassword, default demo creds, change them).

## Detections

| Scenario | Suricata (`suricata/rules/local.rules`) | Wazuh (`wazuh/rules/soclab_rules.xml`) |
|---|---|---|
| `01-recon.sh` | 9000001 ping, 9000002 SYN scan, 9000003 NSE user-agent | 100101 |
| `02-ssh-bruteforce.sh` | 9000010 many SSH connections, 9000011 libssh client | 100102, built-in 5710/5712 |
| `03-ssh-bruteforce-success.sh` | same as above | **100110** login after brute force (level 14) |
| `04-web.sh` | 9000020-24 traversal, /etc/passwd, SQLi, XSS, scanner UA | 100103, 100104 (3 attacks in 2 min) |

Rules can be tested without attacking: `./scripts/test-rules.sh` runs `tests/samples/` through `wazuh-logtest`.

## Notes

- Suricata and the agent use `network_mode: service:victim`, so it behaves like a host IDS. It sees pings to the victim, not a sweep of the whole subnet.
- `HOME_NET` is only the victim, so the attacker counts as external.
- Active response (`firewall-drop` on 5712/5763) is in `wazuh/manager-ossec.conf` but commented out, otherwise scenario 3 never gets a successful login.
- The victim is insecure on purpose. Don't publish its ports.
- `config/`, `generate-certs.yml` and most of `wazuh/manager-ossec.conf` come from [wazuh-docker](https://github.com/wazuh/wazuh-docker) (GPLv2).
