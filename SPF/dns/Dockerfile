FROM alpine:latest
RUN apk add --no-cache dnsmasq
EXPOSE 53/udp 53/tcp
COPY dnsmasq.conf /etc/dnsmasq.conf
COPY start.sh /start.sh
RUN chmod +x /start.sh
ENTRYPOINT /start.sh