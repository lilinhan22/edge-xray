#!/bin/sh
set -e
: "${UUID:?UUID required}"
WSP="${WS_PATH:-/v1ws}"
P="${PORT:-10000}"
cat > /etc/xray.json <<JSON
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "listen": "0.0.0.0",
    "port": ${P},
    "protocol": "vless",
    "settings": {"clients": [{"id": "${UUID}"}], "decryption": "none"},
    "streamSettings": {"network": "ws", "wsSettings": {"path": "${WSP}"}}
  }],
  "outbounds": [{"protocol": "freedom", "settings": {}}]
}
JSON
exec /usr/local/bin/xray run -c /etc/xray.json
