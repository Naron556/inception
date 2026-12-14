FROM alpine:3.20
RUN apk add --no-cache docker-cli curl
COPY tools/monitor.sh /usr/local/bin/monitor.sh
RUN chmod +x /usr/local/bin/monitor.sh
CMD ["/usr/local/bin/monitor.sh"]
