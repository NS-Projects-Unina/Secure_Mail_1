FROM ubuntu:latest
RUN apt-get update && apt-get install -y iproute2 swaks
COPY start.sh /start.sh
RUN chmod +x /start.sh
ENTRYPOINT /start.sh