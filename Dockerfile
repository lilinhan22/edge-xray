FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates tzdata \
 && curl -fsSL https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip -o /tmp/x.zip \
 && unzip -o /tmp/x.zip -d /usr/local/bin >/dev/null \
 && chmod +x /usr/local/bin/xray \
 && rm -f /tmp/x.zip
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 10000
CMD ["/entrypoint.sh"]
