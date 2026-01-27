FROM debian:12

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    systemd \
    iputils-ping \ 
    iptables \
    iproute2 \
    iputils-ping \
    rsyslog \
    cron \
    net-tools \
    procps \
    nano

COPY firewall.sh /usr/local/bin/firewall.sh

RUN chmod +x /usr/local/bin/firewall.sh

CMD ["/usr/local/bin/firewall.sh"]
