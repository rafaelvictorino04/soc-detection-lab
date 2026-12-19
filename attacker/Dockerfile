FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      nmap hydra curl sshpass openssh-client iputils-ping netcat-openbsd dnsutils ca-certificates \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /attacks
CMD ["sleep", "infinity"]
