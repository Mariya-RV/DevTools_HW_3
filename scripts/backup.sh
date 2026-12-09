#!/usr/bin/env bash

set -euo pipefail

if [[ $# -ne 2 ]]; then
    echo "Ошибка: укажите каталог данных и путь к архиву" >&2
    exit 1
fi

data="$1"
archive="$2"

if [[ ! -d "$data" ]]; then
    echo "Ошибка: каталог данных не найден" >&2
    exit 1
fi

if [[ -e "$archive" ]]; then
    echo "Ошибка: архив уже существует" >&2
    exit 1
fi

if ! tar -czf "$archive" -C "$data" .; then
    rm -f -- "$archive"
    echo "Ошибка создания архива" >&2
    exit 1
fi