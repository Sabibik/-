#!/bin/bash
set -u

if [[ $# -eq 0 ]]; then
    echo "Использование: $0 <число1> <число2> ... <числоN>" >&2
    exit 1
fi

SUM=0
COUNT=0
REGEX='^-?[0-9]+(\.[0-9]+)?$'

for arg in "$@"; do
    if [[ $arg =~ $REGEX ]]; then
        SUM=$(echo "$SUM + $arg" | bc -l)
        COUNT=$((COUNT + 1))
    else
        echo "Предупреждение: Аргумент '$arg' не является числом и будет пропущен." >&2
    fi
done

if [[ $COUNT -eq 0 ]]; then
    echo "Ошибка: Не передано ни одного корректного числа для вычисления среднего." >&2
    exit 1
fi

AVG=$(echo "$SUM / $COUNT" | bc -l)

echo "Обработано чисел: $COUNT"
echo "Среднее значение: $AVG"
