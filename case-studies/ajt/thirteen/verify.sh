#!/usr/bin/env bash
# Exact primary certificate and exhaustive Lemma 7.1 checks (including t = 4).
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
python3 -B replay_certificate.py certificate.json --extra-primal 1,6 --extra-primal 2,5 --extra-primal 3,4
python3 -B verify_certificate.py certificate.json
python3 -B verify_lean_literals.py certificate.json ../formal/Thirteen/OrdinarySeven.lean
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
"${CC:-cc}" -O2 -std=c11 lemma71_rows.c -o "$tmp/rows"
"${CC:-cc}" -O3 -std=c11 lemma71_columns.c -o "$tmp/columns"
for t in 2 3 4; do "$tmp/rows" "$t"; done
report=$("$tmp/columns")
printf '%s\n' "$report"
test "$(printf '%s\n' "$report" | grep -c 'non_spanning=0')" -eq 3
echo 'thirteen exact replay: PASS'
