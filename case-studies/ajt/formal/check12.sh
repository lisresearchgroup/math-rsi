#!/usr/bin/env bash
# Build everything and audit the dimension-twelve theorem.
# Fails unless every `#print axioms` list is exactly [propext, Classical.choice, Quot.sound].
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
lake env lean --version

if grep -rnE '\b(sorry|native_decide|unsafe|implemented_by|extern|ofReduceBool|reduceBool|trustCompiler|debug\.skipKernelTC)\b|^[[:space:]]*(private |protected )?axiom\b' \
    Task Twelve Task.lean Twelve.lean; then
  echo 'forbidden token in sources' >&2
  exit 1
fi

lake build

for audit in Audit.lean AuditAffine.lean Audit12.lean Audit12Explicit.lean Audit12Consequences.lean; do
  if ! report=$(lake env lean "$audit" 2>&1); then
    printf '%s\n' "$report" >&2
    exit 1
  fi
  printf '%s\n' "$report"
  awk '
    /depends on axioms: \[/ {
      reading = 1
      seen = 1
      sub(/.*depends on axioms: \[/, "")
    }
    reading {
      axioms = axioms $0
      if ($0 ~ /\]/) {
        gsub(/[[:space:]]/, "", axioms)
        if (axioms != "propext,Classical.choice,Quot.sound]") bad = 1
        reading = 0
        axioms = ""
      }
    }
    END { exit (bad || !seen || reading) }
  ' <<< "$report"
done
echo 'check12: PASS'
