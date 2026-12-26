#!/usr/bin/env bash
# Kopya içinde: bash cek.sh test/gokyuzu/x_test.dart [--name "ad"]  → PNG'ler ./cikti
# Aynı anda en çok 3 işçi koşar (bilgisayar boğulmasın).
kok="$(cd "$(dirname "$0")" && pwd)"; cd "$kok"
kilit="$kok/../kilit"; mkdir -p "$kilit"
while :; do for n in 1 2 3; do
  if mkdir "$kilit/$n" 2>/dev/null; then yer="$kilit/$n"; break 2; fi
  # 6 dakikadan eski kilit sahipsizdir
  [ -n "$(find "$kilit/$n" -maxdepth 0 -mmin +6 2>/dev/null)" ] && rmdir "$kilit/$n" 2>/dev/null
done; sleep 2; done
trap 'rmdir "$yer" 2>/dev/null' EXIT
mkdir -p cikti
/c/flutter/bin/flutter test --no-pub --concurrency=1 "$@" --dart-define=OUT="$(pwd -W)/cikti" > cikti/son.log 2>&1; r=$?
tr '\r' '\n' < cikti/son.log | grep -vE '^\s*$|loading ' | tail -${SATIR:-45}
exit $r
