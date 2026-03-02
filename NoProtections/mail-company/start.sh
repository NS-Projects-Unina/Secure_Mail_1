ip route del default 
ip route add default via 11.2.2.10
service postfix start
service dovecot start
tail -f /dev/null