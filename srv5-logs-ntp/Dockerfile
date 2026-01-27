FROM debian:12

ENV DEBIAN_FRONTEND=noninteractive

# Atualiza e instala serviços necessários
RUN apt update && apt install -y \
    ntp \
    rsyslog \
    logrotate \
    iproute2 \
    procps \
    net-tools \
    && apt clean

# Copia configurações
COPY ntp.conf /etc/ntp.conf
COPY rsyslog.conf /etc/rsyslog.conf

# Cria diretórios de logs
RUN mkdir -p /var/log/remote \
             /var/log/ntp

# Expõe portas
# 123/udp → NTP
# 514/udp e tcp → Syslog
EXPOSE 123/udp
EXPOSE 514/udp
EXPOSE 514/tcp

# Inicia serviços
CMD service ntp start && \
    service rsyslog start && \
    tail -f /var/log/syslog
