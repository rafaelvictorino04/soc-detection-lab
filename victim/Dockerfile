#weak on purpose
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends openssh-server nginx rsyslog \
 && rm -rf /var/lib/apt/lists/*

#in wordlist
RUN useradd -m -s /bin/bash operador \
 && echo 'operador:dragon' | chpasswd

COPY sshd_config /etc/ssh/sshd_config.d/soclab.conf
COPY rsyslog.conf /etc/rsyslog.d/00-soclab.conf
COPY index.html /var/www/html/index.html
COPY entrypoint.sh /entrypoint.sh
#ipv4 only
RUN sed -i '/listen \[::\]/d' /etc/nginx/sites-available/default \
 && chmod +x /entrypoint.sh && mkdir -p /run/sshd

EXPOSE 22 80
ENTRYPOINT ["/entrypoint.sh"]
