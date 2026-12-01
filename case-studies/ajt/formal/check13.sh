#!/usr/bin/env bash
# Check the certificate reduction and its explicitly conditional consequences.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
lake env lean --version
if grep -rnE '\b(sorry|native_decide|unsafe|implemented_by|extern|ofReduceBool|reduceBool|trustCompiler|debug\.skipKernelTC)\b|^[[:space:]]*(private |protected )?axiom\b' Thirteen Thirteen.lean Audit13.lean Audit13Cor.lean; then
  echo 'forbidden token in new sources' >&2
  exit 1
fi
python3 -B ../thirteen/verify_lean_literals.py ../thirteen/certificate.json Thirteen/OrdinarySeven.lean
lake build Thirteen
for audit in Audit13.lean Audit13Cor.lean; do
  report=$(lake env lean "$audit" 2>&1) || { printf '%s\n' "$report" >&2; exit 1; }
  printf '%s\n' "$report"
  expected=2
  if [ "$audit" = Audit13Cor.lean ]; then expected=8; fi
  awk -v expected="$expected" '
    /depends on axioms: \[/ { reading = 1; seen++; sub(/.*depends on axioms: \[/, "") }
    reading { axioms = axioms $0
      if ($0 ~ /\]/) { gsub(/[[:space:]]/, "", axioms)
        if (axioms != "propext,Classical.choice,Quot.sound]") bad = 1
        reading = 0; axioms = "" } }
    END { exit (bad || seen != expected || reading) }
  ' <<< "$report"
done
echo 'check13: PASS (weight-seven hypothesis retained)'
