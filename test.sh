#!/usr/bin/env bash
set -uo pipefail
BASE="${WP_ENV_URL:-http://localhost:8888}"
status() { curl -sS -o /dev/null --max-time 10 -w '%{http_code}' "$1"; }
loc()    { curl -sS -o /dev/null -D - --max-time 10 "$1" | tr -d '\r' | sed -n 's/^[Ll]ocation: //p'; }

for _ in $(seq 30); do [ "$(status "$BASE/")" = 200 ] && break; sleep 1; done

fail=0
check() { # label url expected
  got=$(status "$2")
  if [ "$got" = "$3" ]; then echo "ok   $1 -> $got"
  else echo "FAIL $1 -> $got (want $3)"; fail=1; fi
}

check "control: site up"  "$BASE/"          200
check "pretty route"      "$BASE/random/"   404
check "query variable"    "$BASE/?random=1" 200

[ -z "$(loc "$BASE/random/")" ] || { echo "FAIL /random/ sent a Location header"; fail=1; }
exit $fail
