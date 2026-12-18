#!/usr/bin/env bash
set -euo pipefail

if [[ "$#" -lt 1 ]]; then
	echo "Вы не указали файл" >&2
	exit 2 
fi

file=$1

if [[ ! -f "$file" || ! -r "$file" ]]; then
        echo "Файла '$file' не существует либо недостаточно прав" >&2
        exit 1
fi

echo "Total request:"
wc -l < "$file" |  awk '{print "Количество: ("$1")"}'

echo ""

echo "Status code:"
awk '{print $9}' "$file" | sort | uniq -c | sort -nr |  awk '{printf "%-18s Количество: (%s)\n", "Код: ("$2")", $1}'

echo ""

echo "5xx error:"
awk '{print $9}' "$file" | grep -Ec "^5[0-9]{2}$" |  awk '{print "Количество: ("$1")"}' || true

echo ""

echo "Top 5 IPs:"
awk '{print $1}' "$file" | sort | uniq -c | sort -nr | head -n 5 | awk '{printf "%-18s Количество: (%s)\n", "Айпи: ("$2")", $1}'

echo ""

echo "Top 5 URLs:"
awk '{print $7}' "$file" | sort | uniq -c | sort -nr | head -n 5 | awk '{printf "%-18s Количество: (%s)\n", "Запрос: ("$2")", $1}'

