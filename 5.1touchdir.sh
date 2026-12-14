#!/bin/bash
set -u

if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <путь_к_директории>" >&2
    exit 1
fi

DIR_PATH="$1"

if [[ -d "$DIR_PATH" ]]; then
    echo "Директория уже существует: $DIR_PATH"
    exit 0
fi

if mkdir -p "$DIR_PATH" 2>/dev/null; then
    echo "Директория успешно создана: $DIR_PATH"
else
    echo "Ошибка: Невозможно создать директорию '$DIR_PATH'. Недостаточно прав." >&2
    exit 1
fi

