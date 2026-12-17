#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]
	then echo "Введите адрес сайта для проверки" >&2
	     exit 2
fi

timestate=$(date "+%F %T")
url="$1"
code=$(curl -s -o /dev/null -w "%{http_code}" "$url" --connect-timeout 2 --max-time 5 || true )

if [ "$code" = "200" ]
	then echo "$timestate" OK "($code)" 
	exit 0 
else echo "$timestate" FAIL "($code)" >&2
     exit 1 
fi
