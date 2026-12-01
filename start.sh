#!/bin/sh
set -eu
case "${STUDIO_UPSTREAM_HOST:-}" in
    ''|*[!a-zA-Z0-9.-]*|.*|*.|*..*|-*|*-)
        echo "Set STUDIO_UPSTREAM_HOST to the Studio hostname without scheme, path or port." >&2
        exit 1 ;;
esac
port=${STUDIO_UPSTREAM_PORT:-443}
case "$port" in
    *[!0-9]*|??????*) echo "STUDIO_UPSTREAM_PORT must be a TCP port number." >&2; exit 1 ;;
esac
if [ "$port" -lt 1 ] || [ "$port" -gt 65535 ]; then
    echo "STUDIO_UPSTREAM_PORT must be between 1 and 65535." >&2
    exit 1
fi
exec caddy run --config /etc/caddy/Caddyfile --adapter caddyfile
