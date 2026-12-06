
#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PYTHON="$PROJECT_DIR/.venv/bin/python"

if [[ $# -ne 3 ]]; then
    echo "Ошибка: укажите каталог CSV, каталог отчётов и каталог логов" >&2
    exit 2
fi

INPUT_DIR="$1"
REPORT_DIR="$2"
LOG_DIR="$3"

if [[ ! -d "$INPUT_DIR" ]]; then
    echo "Ошибка: входной каталог не существует" >&2
    exit 2
fi

if ! mkdir -p -- "$REPORT_DIR" "$LOG_DIR"; then
    echo "Ошибка: не удалось создать каталоги результатов" >&2
    exit 2
fi

if [[ ! -w "$REPORT_DIR" || ! -w "$LOG_DIR" ]]; then
    echo "Ошибка: каталоги результатов недоступны для записи" >&2
    exit 2
fi

processed=0
failed=0
shopt -s nullglob

for csv_file in "$INPUT_DIR"/*.csv; do
    if [[ ! -f "$csv_file" || -L "$csv_file" ]]; then
        continue
    fi

    filename="$(basename "$csv_file" .csv)"
    report_file="$REPORT_DIR/$filename.json"
    log_file="$LOG_DIR/$filename.log"

    if "$PYTHON" "$PROJECT_DIR/app/analyzer.py" \
        "$csv_file" --output "$report_file" 2>"$log_file"; then
        processed=$((processed + 1))
    else
        rm -f -- "$report_file"
        failed=$((failed + 1))
    fi
done

if [[ $processed -eq 0 && $failed -eq 0 ]]; then
    echo "Ошибка: в каталоге нет подходящих CSV-файлов" >&2
    exit 2
fi

printf 'processed=%d failed=%d\n' "$processed" "$failed"

if [[ $failed -gt 0 ]]; then
    exit 1
fi

exit 0
