# 📘 Projeto Final – ASA2

## 1. Visão Geral do Projeto

Este projeto tem como objetivo a **implantação de uma infraestrutura corporativa completa**, baseada em **serviços distribuídos**, utilizando **Docker**, **Linux (Debian)** e **serviços de rede corporativos**, com foco em **autenticação centralizada, segurança, banco de dados, correio eletrônico, firewall e auditoria**.

O ambiente simula uma empresa fictícia (**turismo.local**), contemplando autenticação LDAP, servidor de e‑mail, banco de dados corporativo, firewall e servidor de logs/tempo.

O projeto foi desenvolvido de forma **modular**, com **5 servidores independentes**, interligados por uma rede Docker bridge, permitindo isolamento, controle e fácil reprodução.

---

## 2. Tecnologias Utilizadas

* Docker e Docker Compose
* Debian GNU/Linux (containers)
* OpenLDAP
* MariaDB
* Postfix + Dovecot
* PAM / NSS
* Firewall (iptables / nftables)
* Syslog
* NTP

---

## 3. Estrutura Geral do Projeto

```
ASA2_ProjetoFinal/
├── docker-compose.yml
├── README.md
├── srv1-ldap-samba/
│   └── Dockerfile
├── srv2-firewall/
│   └── Dockerfile
├── srv3-mail/
│   └── Dockerfile
├── srv4-database/
│   └── Dockerfile
├── srv5-logs-ntp/
│   └── Dockerfile
└── evidencias/
```

---

## 4. Diagrama Estrutural da Infraestrutura

```
                +---------------------+
                |  srv5-logs-ntp      |
                |  (Logs + NTP)       |
                +----------+----------+
                           |
+------------+    +--------+--------+    +--------------+
| srv3-mail  |----|  Rede Docker     |----| srv4-database|
| SMTP/IMAP  |    | corp_net         |    | MariaDB      |
+------------+    +--------+--------+    +--------------+
                           |
                +----------+----------+
                | srv1-ldap-samba    |
                | Autenticação LDAP  |
                +----------+----------+
                           |
                +----------+----------+
                | srv2-firewall      |
                | Controle de tráfego|
                +---------------------+
```

---

## 5. Descrição dos Servidores

### 🔹 Servidor 1 – LDAP / Samba

**Função:**

* Autenticação centralizada de usuários
* Armazenamento de usuários, grupos e aliases

**Principais serviços:**

* slapd (OpenLDAP)

**Base LDAP:**

```
dc=turismo,dc=local
```

**Estrutura:**

* ou=users
* ou=groups
* ou=aliases

---

### 🔹 Servidor 2 – Firewall

**Função:**

* Controle de tráfego entre servidores
* Regras de segurança

**Serviços:**

* iptables / nftables

**Regras implementadas:**

* Liberação LDAP (389)
* Liberação SMTP/IMAP
* Bloqueio por padrão

---

### 🔹 Servidor 3 – Servidor de E‑mail

**Função:**

* Envio e recebimento de e‑mails corporativos

**Serviços:**

* Postfix (SMTP)
* Dovecot (IMAP)

**Integração:**

* Autenticação LDAP
* Grupos e aliases corporativos

---

### 🔹 Servidor 4 – Banco de Dados

**Função:**

* Armazenamento de dados corporativos
* Controle de acesso por perfil

**Serviços:**

* MariaDB

**Funcionalidades:**

* CRUD completo
* Controle de privilégios
* Backup e restauração

---

### 🔹 Servidor 5 – Logs e NTP

**Função:**

* Centralização de logs
* Sincronização de horário

**Serviços:**

* rsyslog
* NTP

---

## 6. Rede Docker

Rede criada para interligar todos os serviços:

```bash
docker network create corp_net
```

Todos os containers estão conectados a esta rede.

---

## 7. Como Reproduzir o Projeto

### 7.1 Clonar o Repositório

```bash
git clone https://github.com/seuusuario/ASA2_ProjetoFinal.git
cd ASA2_ProjetoFinal
```

### 7.2 Subir os Containers

```bash
docker compose up -d
```

### 7.3 Verificar Containers

```bash
docker ps
```

---

## 8. Testes Básicos

### LDAP

```bash
ldapsearch -x -H ldap://srv1-ldap-samba -b dc=turismo,dc=local
```

### Banco de Dados

```bash
mysql -u root -p
SHOW DATABASES;
```

### E‑mail

```bash
telnet srv3-smtp 25
```

### Logs

```bash
logger "Teste de log"
```

---

## 9. Evidências Geradas

* Listagem de usuários LDAP
* CRUD no MariaDB
* Logs centralizados
* Testes de conectividade
* Controle de acesso por perfil

---

## 10. Conclusão

O projeto demonstra a implantação de uma **infraestrutura corporativa funcional**, integrando múltiplos serviços críticos de rede, com foco em **segurança, autenticação centralizada, organização e boas práticas**.

Toda a solução é **reproduzível, modular e escalável**, atendendo plenamente aos objetivos propostos para a disciplina ASA2.

---

📌 **Autor:** Raquel Grilo Monteiro
📚 **Disciplina:** Administração Avançada  de Serviços de Rede
