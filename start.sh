#!/bin/sh
set -e
PORT="${PORT:-10000}"
echo "starting sing-box on port $PORT"
sed "s/__PORT__/$PORT/g" /config.tpl.json > /config.json
cat /config.json
exec sing-box run -c /config.json
