FROM debian:12

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt upgrade -y \
    && apt install -y \
    systemd \
    iproute2 \
    iputils-ping \
    net-tools \
    nano \
    procps \
    rsyslog \
    cron \
    && apt clean


CMD ["sleep", "infinity"]