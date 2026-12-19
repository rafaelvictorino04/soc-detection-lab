#!/bin/bash
#no systemd
set -e
mkdir -p /var/log/nginx
touch /var/log/auth.log /var/log/nginx/access.log /var/log/nginx/error.log
chown syslog:adm /var/log/auth.log 2>/dev/null || true

#no kernel log
sed -i 's/^module(load="imklog"/#&/' /etc/rsyslog.conf
rm -f /run/rsyslogd.pid
rsyslogd
nginx
exec /usr/sbin/sshd -D
