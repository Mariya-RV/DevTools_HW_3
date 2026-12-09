#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PYTHON="$PROJECT_DIR/.venv/bin/python"

if [[ ! -x "$PYTHON" ]]; then
    echo "Ошибка: виртуальное окружение .venv не найдено или недоступно" >&2
    exit 1
fi

export HOST="${HOST:-127.0.0.1}"
export PORT="${PORT:-8080}"
export DATA_DIR="${DATA_DIR:-$PROJECT_DIR/work/data}"

exec "$PYTHON" "$PROJECT_DIR/app/server.py"