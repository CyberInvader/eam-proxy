FROM caddy:2.11.9-alpine AS upstream
FROM alpine:3.23
COPY --from=upstream /usr/bin/caddy /usr/bin/caddy
COPY --from=upstream /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY Caddyfile /etc/caddy/Caddyfile
COPY start.sh /usr/local/bin/start-proxy
ENV XDG_CONFIG_HOME=/tmp/config XDG_DATA_HOME=/tmp/data
USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["/bin/sh", "/usr/local/bin/start-proxy"]
