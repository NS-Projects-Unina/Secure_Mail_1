FROM ubuntu:latest
RUN apt-get update && apt-get install -y iproute2 postfix

COPY main.cf /etc/postfix/main.cf

EXPOSE 25

COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT /start.sh