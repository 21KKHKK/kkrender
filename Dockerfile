FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates
RUN curl -fsSL -o /tmp/sb.zip https://github.com/SagerNet/sing-box/releases/download/v1.14.3/sing-box-1.14.3-linux-amd64.zip \
 && unzip -q /tmp/sb.zip -d /tmp \
 && mv /tmp/sing-box-1.14.3-linux-amd64/sing-box /usr/local/bin/sing-box \
 && rm -rf /tmp/sb.zip \
 && sing-box version
COPY start.sh /start.sh
COPY config.tpl.json /config.tpl.json
RUN chmod +x /start.sh
CMD ["/start.sh"]
