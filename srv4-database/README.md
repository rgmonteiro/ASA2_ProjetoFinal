# srv4-database â€” Servidor de Banco de Dados

## í³Œ DescriÃ§Ã£o
Este servidor Ã© responsÃ¡vel pelo serviÃ§o de banco de dados do projeto, utilizando **MariaDB**.
Ele armazena os dados corporativos da aplicaÃ§Ã£o e mantÃ©m os usuÃ¡rios, permissÃµes e estruturas necessÃ¡rias
para integraÃ§Ã£o com os demais servidores do ambiente.

---

## í·± ServiÃ§os Utilizados
- MariaDB 10.11
- Sistema operacional: Debian 12
- ExecuÃ§Ã£o em container Docker

---

## í³‚ Estrutura de DiretÃ³rios

# srv4-database â€” Servidor de Banco de Dados

## í³Œ DescriÃ§Ã£o
Este servidor Ã© responsÃ¡vel pelo serviÃ§o de banco de dados do projeto, utilizando **MariaDB**.
Ele armazena os dados corporativos da aplicaÃ§Ã£o e mantÃ©m os usuÃ¡rios, permissÃµes e estruturas necessÃ¡rias
para integraÃ§Ã£o com os demais servidores do ambiente.

---

## í·± ServiÃ§os Utilizados
- MariaDB 10.11
- Sistema operacional: Debian 12
- ExecuÃ§Ã£o em container Docker

---

## í³‚ Estrutura de DiretÃ³rios

# srv4-database â€” Servidor de Banco de Dados

## í³Œ DescriÃ§Ã£o
Este servidor Ã© responsÃ¡vel pelo serviÃ§o de banco de dados do projeto, utilizando **MariaDB**.
Ele armazena os dados corporativos da aplicaÃ§Ã£o e mantÃ©m os usuÃ¡rios, permissÃµes e estruturas necessÃ¡rias
para integraÃ§Ã£o com os demais servidores do ambiente.

---

## í·± ServiÃ§os Utilizados
- MariaDB 10.11
- Sistema operacional: Debian 12
- ExecuÃ§Ã£o em container Docker

---

## í³‚ Estrutura de DiretÃ³rios


---

## í²¾ Dumps de Banco de Dados

### í³ Banco principal
- **empresa_db.sql**
  - Estrutura completa do banco
  - Dados das tabelas
  - Triggers, events e routines

### í±¤ UsuÃ¡rios e privilÃ©gios
- **usuarios.sql**
  - UsuÃ¡rios do MariaDB
  - PermissÃµes e privilÃ©gios

---

## â–¶ï¸ Comandos Utilizados para Backup

### Dump do banco de dados principal
```bash
mysqldump -u root -p \
  --databases empresa_db \
  --routines --triggers --events \
  > /srv4-database/dumps/empresa_db.sql

## Restaurar banco principal
mysql -u root -p < empresa_db.sql

## Restaurar usuÃ¡rios
mysql -u root -p < usuarios.sql

