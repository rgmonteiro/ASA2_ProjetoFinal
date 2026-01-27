ping srv2-firewall
exit
hostname
apt update
apt install -y slapd ldap-utils
slapcat | grep dn:
dpkg-reconfigure slapd
dpkg-reconfigure slapd
slapcat | grep dn:
pkill slapd
apt purge -y slapd ldap-utils
rm -rf /etc/ldap
rm -rf /var/lib/ldap
rm -rf /var/backups/slapd*
export DEBIAN_FRONTEND=dialog
apt update
apt install -y slapd ldap-utils
slapcat | grep dn:
pkill slapd
apt purge -y slapd ldap-utils
rm -rf /etc/ldap
rm -rf /var/lib/ldap
rm -rf /var/backups/slapd*
export DEBIAN_FRONTEND=dialog
apt update
apt install -y slapd ldap-utils
slapcat | grep dn:
pkill slapd
rm -rf /var/lib/ldap/*
rm -rf /etc/ldap/slapd.d/*
nano base-config.ldif
slappasswd
nano base-config.ldif
[200~slapadd -F /etc/ldap/slapd.d -l base-config.ldif
slapadd -F /etc/ldap/slapd.d -l base-config.ldif
mkdir -p /etc/ldap/slapd.d
mkdir -p /var/lib/ldap
chown -R openldap:openldap /etc/ldap /var/lib/ldap
nano /etc/ldap/slapd.conf
slappasswd
nano /etc/ldap/slapd.conf
slaptest -f /etc/ldap/slapd.conf -F /etc/ldap/slapd.d
nano /etc/ldap/slapd.conf
apt update
apt install -y slapd-mdb
nano /etc/ldap/slapd.conf
rm -rf /etc/ldap/slapd.d/*
rm -rf /var/lib/ldap/*
slaptest -f /etc/ldap/slapd.conf -F /etc/ldap/slapd.d
pkill slapd || true
apt purge -y slapd ldap-utils
apt autoremove -y
rm -rf /etc/ldap
rm -rf /var/lib/ldap
rm -rf /var/run/slapd
mkdir -p /etc/ldap /var/lib/ldap
chown -R openldap:openldap /etc/ldap /var/lib/ldap || true
apt update
apt install -y slapd ldap-utils
apt install -y dialog
export DEBIAN_FRONTEND=dialog
dpkg-reconfigure slapd
slapd -h "ldap:/// ldapi:///" &
slapcat | grep dn:
ldapwhoami -x -D cn=admin,dc=turismo,dc=local -W
nano ou.ldif
ldapadd -x -D cn=admin,dc=turismo,dc=local -W -f ou.ldif
ldapsearch -x -b dc=turismo,dc=local ou
nano groups.ldif
ldapadd -x -D cn=admin,dc=turismo,dc=local -W -f groups.ldif
ldapsearch -x -b ou=groups,dc=turismo,dc=local cn
slappasswd
nano users.ldif
ldapadd -x -D cn=admin,dc=turismo,dc=local -W -f users.ldif
ldapsearch -x -b ou=users,dc=turismo,dc=local uid
ldapsearch -x -b ou=groups,dc=turismo,dc=local cn
exit
nano grupos-aliases.ldif

rm grupos-aliases.ldif
nano grupos-aliases.ldif
ldapadd -x -D cn=admin,dc=turismo,dc=local -W -f grupos-aliases.ldif
ldapsearch -x -b ou=aliases,dc=turismo,dc=local
exit
nano /etc/default/slapd
chown -R openldap:openldap /var/lib/ldap
chown -R openldap:openldap /etc/ldap/slapd.d
pkill slapd
slapd -h "ldap://0.0.0.0:389 ldapi:///" -u openldap -g openldap
ss -lntp | grep 389
ps aux | grep slapd
ls -ld /etc/ldap/slapd.d
ls -l /etc/ldap/slapd.d/cn=config
slapd \
-h "ldap://0.0.0.0:389 ldapi:///" \
slapd \ 
slapd \ 
slapd -h "ldap://0.0.0.0:389 ldapi:///" -u openldap -g openldap
ps aux | grep slapd
ss -lntp | grep 389
ldapwhoami -x -H ldap://localhost:389 -D "uid=lara,ou=users,dc=turismo,dc=local" -W
ldapsearch -x -H ldap://localhost:389 -b "uid=lara,ou=users,dc=turismo,dc=local" userPassword
ldapsearch -Y EXTERNAL -H ldapi:/// -b cn=config olcAccess
ss -lntp | grep slapd
ps aux | grep slapd
pkill slapd
ps aux | grep slapd
slapd \
slapd \ 
slapd \ 
slapd \ 
pkill slapd
slapd -h "ldap://0.0.0.0:389 ldapi:///" -u openldap -g openldap -d 0 &
ss -lntp | grep slapd
ldapsearch -Y EXTERNAL -H ldapi:/// -b cn=config olcAccess
ss -lntp | grep slapd
ss -lx | grep slapd
exit
hostname
rsyslogd -v
rsyslogd
ps aux | grep rsyslog
nano /etc/rsyslog.d/90-central-logs.conf
pkill rsyslogd
rsyslogd
logger "TESTE CLIENTE -> SRV5 ($(hostname))"
logger "TESTE FINAL CLIENTE SRV1"
exit
ss -lntp | grep 389
nano /etc/default/slapd
service sladp status
service sladp restart
sladp
slapd
service slapd status
nc -zv srv1-ldap-samba 389
dpkg -l | grep slapd
nano /etc/default/slapd
service slapd restart
service slapd status
ss -lntp | grep 389
ip a
hostname
hostnamectl set-hostname srv1-ldap-samba
nano /etc/hosts
exit
