#!/usr/bin/env bash

set -euo pipefail

url="$1"

status=$(curl -sS --max-time 3 -o /dev/null \
    -w '%{http_code}' "$url")

[[ "$status" == "200" ]]