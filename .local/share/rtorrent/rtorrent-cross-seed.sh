#!/bin/sh

# Use absolute path to curl if necessary
# (uncomment the next line and adjust if curl is not in the default PATH)
# CURL=/usr/bin/curl

API_KEY="PUT YOUR API KEY HERE"
BASE_URL="http://10.0.0.1:2468"

${CURL:-curl} -sS -XPOST "${BASE_URL}/api/webhook?apikey=${API_KEY}" \
  -d "infoHash=$2" \
  >/dev/null 2>&1

# Always succeed from rTorrent’s point of view
exit 0
