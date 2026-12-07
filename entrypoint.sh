#!/bin/sh
# Generates the xray config at container start from environment variables.
# UUID and PORT are injected by the platform; nothing secret is baked into the image.
set -e
PORT="${PORT:-8080}"
if [ -z "$UUID" ]; then
  echo "UUID env var is required" >&2
  exit 1
fi
cat > /app/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "port": ${PORT},
    "listen": "0.0.0.0",
    "protocol": "vless",
    "settings": {"clients": [{"id": "${UUID}", "flow": ""}], "decryption": "none"},
    "streamSettings": {"network": "ws", "wsSettings": {"path": "/vless"}}
  }],
  "outbounds": [{"protocol": "freedom", "tag": "direct"}]
}
EOF
exec /usr/local/bin/xray run -config /app/config.json
