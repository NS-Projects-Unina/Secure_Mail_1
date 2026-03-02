FROM roundcube/roundcubemail:latest

RUN apt-get update && apt-get install -y iproute2

RUN mkdir -p /entrypoint-tasks/pre-setup
COPY start.sh /entrypoint-tasks/pre-setup/
RUN chmod +x /entrypoint-tasks/pre-setup/start.sh


