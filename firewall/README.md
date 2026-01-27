# srv2-firewall ‚Äî Servidor de Firewall

## Ì≥å Descri√ß√£o
Servidor respons√°vel pelo controle de tr√°fego da rede corporativa,
implementando regras de firewall para segmenta√ß√£o, seguran√ßa e controle de acesso
entre os servidores do projeto.

---

## Ì¥• Tecnologias Utilizadas
- Firewall Linux (iptables / nftables)
- Docker
- Debian Linux

---

## Ì≥Ç Estrutura de Diret√≥rios


---

## Ìª°Ô∏è Regras Implementadas
- Permiss√£o de tr√°fego interno controlado
- Bloqueio de acessos externos n√£o autorizados
- Libera√ß√£o espec√≠fica de servi√ßos (LDAP, SMTP, DB)

---

## ‚ñ∂Ô∏è Comandos Utilizados

### Visualizar regras iptables
```bash
iptables -L -n -v

## Aplicar regras
iptables-restore < iptables.rules

#nftables
nft list ruleset
nft -f nftables.conf
