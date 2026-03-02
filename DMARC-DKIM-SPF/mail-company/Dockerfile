FROM ubuntu:latest
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iproute2 postfix\ 
                                            postfix-policyd-spf-python dovecot-imapd dovecot-lmtpd\
                                            dovecot-sieve opendkim opendmarc

RUN useradd -m victim && echo "victim:victim" | chpasswd

RUN mkdir -p /etc/dovecot/sieve

RUN adduser postfix opendkim
RUN mkdir -m o-rwx /var/spool/postfix/opendkim
RUN chown opendkim: /var/spool/postfix/opendkim

RUN adduser postfix opendmarc
RUN mkdir -m o-rwx /var/spool/postfix/opendmarc
RUN chown opendmarc: /var/spool/postfix/opendmarc

COPY main.cf /etc/postfix/main.cf
COPY master.cf /etc/postfix/master.cf
COPY dovecot.conf /etc/dovecot/dovecot.conf
COPY spam-filter.sieve /etc/dovecot/sieve/spam-filter.sieve
COPY --chown=opendkim --chmod=600 ./dkim-keys/default.private /etc/dkimkeys/default.private
COPY opendkim.conf /etc/opendkim.conf
COPY opendmarc.conf /etc/opendmarc.conf

EXPOSE 25 143

COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT /start.sh
