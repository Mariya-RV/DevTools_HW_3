#!/usr/bin/env bash

set -euo pipefail

url="$1"
csv="$2"
output="$3"

tmp=$(mktemp "$output.XXXXXX")

trap 'rm -f -- "$tmp"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

if ! status=$(curl -sS --max-time 10 \
    -F "file=@$csv" -o "$tmp" \
    -w '%{http_code}' "$url/reports"); then
    echo "Ошибка загрузки файла" >&2
    exit 1
fi

if [[ "$status" != "201" ]]; then
    echo "Ошибка: HTTP $status" >&2
    exit 1
fi

mv -f -- "$tmp" "$output"