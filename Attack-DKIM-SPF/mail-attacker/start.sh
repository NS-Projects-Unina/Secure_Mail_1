ip route del default 
ip route add default via 11.1.1.10
service postfix start
service opendkim start
tail -f /dev/null