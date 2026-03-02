ip route del default 
ip route add default via 11.2.2.10
service postfix start
service dovecot start
service opendkim start
service opendmarc start
sievec /etc/dovecot/sieve/spam-filter.sieve
tail -f /dev/null