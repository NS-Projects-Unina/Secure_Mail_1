FROM ubuntu:latest
RUN apt-get update && apt-get install -y iproute2 postfix dovecot-imapd dovecot-lmtpd \
                                            postfix-policyd-spf-python dovecot-sieve

RUN useradd -m victim && echo "victim:victim" | chpasswd
RUN mkdir -p /etc/dovecot/sieve

COPY main.cf /etc/postfix/main.cf
COPY master.cf /etc/postfix/master.cf
COPY dovecot.conf /etc/dovecot/dovecot.conf
COPY spam-filter.sieve /etc/dovecot/sieve/spam-filter.sieve

EXPOSE 25 143

COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT /start.sh
