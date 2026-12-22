# Verification

The target is the exact Bare theorem
`LCCExpLB.linear_3lcc_exp_lower_bound` in `/app/Task/Basic.lean`.
Its proof supplies `C = 10000000` and uses the original
`twoLDCLowerBoundProp` premise.

## Build and source checks

- `lake build Task` ran in `/app` on Lean `v4.33.0-rc1` with the
  pinned local Mathlib. Exit status 0. Lake built `Task.Basic` and the
  `Task` entry module. Its source diagnostics are linter warnings.
  [Build log](lake-build.log) · Exit status (`lake-build.exit`)
- The source check compared the fixed prefix, theorem header and checkpoint
  markers against the supplied source, and scanned the submission
  restrictions. It recorded the final source hash.
  Check (`submission-check.log`) · Hash (`submission.sha256`)
- The proof derivation and reduction to the original input appear in
  [PROOF_DRAFT.md](PROOF_DRAFT.md). Focused formal receipts are linked in
  [the ARIS wiki](research-wiki/ideas/correction-chain-lifting.md).

## Export audit

The independent import command `lake env lean -j 1 /research/Audit.lean`
exited 0. It imported the built `Task` entrypoint and printed the original
theorem type. The exported proof depends on exactly `propext`,
`Classical.choice`, and `Quot.sound`.
Audit source (`Audit.lean`) · [Output](axioms.log) · Exit status (`axioms.exit`)

## Review scope

A fresh native Codex reviewer checked the mathematical route and original
statement. A separate fresh native reviewer checked the actual submission and export
receipts. Cross-family reviewer checkpoints could
not be performed under the benchmark restrictions.
[Candidate receipt](.aris/traces/native-candidate-review.md) ·
[Export receipt](.aris/traces/native-export-review.md) ·
[Checkpoint scope](.aris/traces/checkpoint-scope.md)

The official independent verifier will run after handoff.
