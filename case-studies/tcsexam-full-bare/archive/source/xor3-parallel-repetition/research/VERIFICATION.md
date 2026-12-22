# Verification: PROOF_READY

Only `/app/Task/Basic.lean` is handed off. `FORMAL_SPEC.md` scopes the task. The exact installed file is identified by `submission.sha256` and the hash was rechecked after building. Independent post-handoff verification has not run; these are development checks.

## Development checks

- Baseline: real `lake build Task` (`baseline-build.log`), with the expected initial gap warning.
- Scoped checks: `REVIEW_RECEIPTS.md` and `freiman.md`; pinned Lean and printed transitive axioms for Probability and the two uniform-case modules. These do not yet establish the original export.
- Candidate assembly: `assemble_candidate.py` concatenates only within-run helper modules and verifies the exact Bare baseline fingerprint and slot string before producing `Assembly.lean`. `AssemblyFocused.lean` intentionally substitutes an explicit subset of pinned imports for turnaround. `assembly-focused3.log` records its successful diagnostic check (previous failed iterations in `assembly-focused1.log` and `assembly-focused2.log`). The two assemblies agree byte-for-byte after excluding the import lines.
- Submission identity: `assemble_candidate.py --check-zones` passed against the Bare baseline for the installed candidate, preserving the fixed zone, exact theorem header and both checkpoint markers. The installed candidate is byte-for-byte the exact `Assembly.lean` using the fixed `import Mathlib` line.
- Independent math reviews: `REVIEW_RECEIPTS.md`, with source artifacts `transfer-review.md`, `reduction.md`, and `FINAL_BRIDGE_REVIEW.md`. These check mathematical scope and the final bridge, not the final Lean export. No permitted cross-family reviewer transport was available; no such audit is claimed.

## Final checks

- Exact project build: `cd /app && lake build Task`, Lean 4.33.0-rc1 / Lake 5.0.0-src+62eed1d. Exit 0; `final-lake-build.log` ends with `Build completed successfully (8691 jobs).`
- Export audit: `cd /app && lake env lean /research/DevelopmentAudit.lean`, which imports the built `Task.Basic`. Exit 0; `final-axioms.log` prints `'XOR3PR.xor3_parallel_repetition' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Protected content: `assemble_candidate.py --check-zones` reconstructed the supplied bytes for the fixed part, theorem header and checkpoint markers, matching the Bare baseline hash. `cmp` matches the installed file to `Assembly.lean`. The final source has no gaps or prohibited declarations or commands.
