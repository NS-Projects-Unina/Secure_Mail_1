FROM ubuntu:latest
RUN apt-get update && apt-get install -y iproute2 postfix dovecot-imapd dovecot-lmtpd

RUN useradd -m victim && echo "victim:victim" | chpasswd

COPY main.cf /etc/postfix/main.cf
COPY dovecot.conf /etc/dovecot/dovecot.conf

EXPOSE 25 143

COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT /start.sh
