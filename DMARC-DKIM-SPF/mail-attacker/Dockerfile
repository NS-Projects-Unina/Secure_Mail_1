FROM ubuntu:latest
RUN apt-get update && apt-get install -y iproute2 postfix opendkim

RUN adduser postfix opendkim
RUN mkdir -m o-rwx /var/spool/postfix/opendkim
RUN chown opendkim: /var/spool/postfix/opendkim

COPY main.cf /etc/postfix/main.cf
COPY --chown=opendkim --chmod=600 ./dkim-keys/default.private /etc/dkimkeys/default.private
COPY opendkim.conf /etc/opendkim.conf
COPY ./dkim-keys/key.table /etc/dkimkeys/key.table
COPY ./dkim-keys/signing.table /etc/dkimkeys/signing.table

EXPOSE 25

COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT /start.sh