#!/bin/bash

### ==============================
### LIMPEZA INICIAL
### ==============================
iptables -F
iptables -X
iptables -t nat -F
iptables -t nat -X
iptables -t mangle -F
iptables -t mangle -X

### ==============================
### POLÍTICAS PADRÃO
### ==============================
iptables -P INPUT DROP
iptables -P OUTPUT ACCEPT
iptables -P FORWARD DROP

### ==============================
### LOOPBACK
### ==============================
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT

### ==============================
### CONEXÕES ESTABELECIDAS
### ==============================
iptables -A INPUT   -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

### ==============================
### NAT - MASQUERADE
### ==============================
iptables -t nat -A POSTROUTING -s 172.18.0.0/16 -o eth0 -j MASQUERADE

### ==============================
### CADEIAS PERSONALIZADAS
### ==============================
iptables -N LOGGING
iptables -N PROTECAO_SSH
iptables -N TRAFEGO_INTERNO

### ==============================
### LOGGING
### ==============================
iptables -A LOGGING -m limit --limit 5/min -j LOG \
--log-prefix "FW DROP: " --log-level 4
iptables -A LOGGING -j DROP

### ==============================
### PROTEÇÃO SSH (ANTI-BRUTE FORCE)
### ==============================
iptables -A PROTECAO_SSH -m recent --name SSH --set
iptables -A PROTECAO_SSH -m recent --name SSH \
--update --seconds 60 --hitcount 4 -j DROP
iptables -A PROTECAO_SSH -j ACCEPT

### ==============================
### TRAFEGO INTERNO
### ==============================
iptables -A TRAFEGO_INTERNO -s 172.18.0.0/16 -j ACCEPT

### ==============================
### REGRAS DE FORWARD
### ==============================
iptables -A FORWARD -s 172.18.0.0/16 -j TRAFEGO_INTERNO

### ==============================
### DNS
### ==============================
iptables -A OUTPUT -p udp --dport 53 -j ACCEPT
iptables -A OUTPUT -p tcp --dport 53 -j ACCEPT
iptables -A FORWARD -p udp --dport 53 -j ACCEPT
iptables -A FORWARD -p tcp --dport 53 -j ACCEPT

### ==============================
### SSH NO FIREWALL
### ==============================
iptables -A INPUT -p tcp --dport 22 -m conntrack --ctstate NEW -j PROTECAO_SSH

### ==============================
### MITIGAÇÃO SYN FLOOD
### ==============================
iptables -A INPUT -p tcp --syn -m limit --limit 10/s --limit-burst 20 -j ACCEPT

### ==============================
### ICMP (PING CONTROLADO)
### ==============================
iptables -A INPUT -p icmp -m limit --limit 1/s -j ACCEPT

### ==============================
### LOG FINAL
### ==============================
iptables -A INPUT -j LOGGING
iptables -A FORWARD -j LOGGING
