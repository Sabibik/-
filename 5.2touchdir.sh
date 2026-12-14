#!/bin/bash
set -u

if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <имя_пользователя>" >&2
    exit 1
fi

USERNAME="$1"

HOME_DIR=$(getent passwd "$USERNAME" | cut -d: -f6)

if [[ -n "$HOME_DIR" ]]; then
    echo "Домашняя директория пользователя $USERNAME: $HOME_DIR"
else
    echo "Ошибка: Пользователь '$USERNAME' не найден в системе." >&2
    exit 1
fi
