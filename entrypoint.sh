#!/bin/sh
set -e
: "${UUID:?UUID environment variable is required}"
sed "s|\${UUID}|${UUID}|g" /config.json.template > /config.json
exec /usr/local/bin/xray run -c /config.json
