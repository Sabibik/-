#!/bin/bash
set -u

if [[ $# -ne 3 ]]; then
    echo "Использование: $0 <число1> <число2> <операция>" >&2
    echo "Операции: +, -, *, /" >&2
    exit 1
fi

NUM1="$1"
NUM2="$2"
OP="$3"

REGEX='^-?[0-9]+(\.[0-9]+)?$'
if [[ ! $NUM1 =~ $REGEX ]] || [[ ! $NUM2 =~ $REGEX ]]; then
    echo "Ошибка: Первые два аргумента должны быть числами." >&2
    exit 1
fi

case "$OP" in
    +)
        echo "$NUM1 + $NUM2" | bc -l
        ;;
    -)
        echo "$NUM1 - $NUM2" | bc -l
        ;;
    \*)
        echo "$NUM1 * $NUM2" | bc -l
        ;;
    /)
        if (( $(echo "$NUM2 == 0" | bc -l) )); then
            echo "Ошибка: Деление на ноль невозможно." >&2
            exit 1
        fi
        echo "$NUM1 / $NUM2" | bc -l
        ;;
    *)
        echo "Неизвестная операция"
        exit 1
        ;;
esac
