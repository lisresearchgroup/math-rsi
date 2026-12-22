# Verification

The original `PCPAlphabetSoundness.maximal_zoomout_count` is proved
in [Task/Basic.lean](../Basic.lean). Its exported statement
retains the original instances and the two packaged assumptions.
[Mathematical derivation](PROOF.md)

## Final source and kernel evidence

The source SHA-256 is
`a6daa22cfe56bf3bba32d598314eb3d86bec44a3aa98f23eac3e85a46a96a9dc`.
A byte comparison with the initial file passed for the fixed zone
and checkpoint theorem header. The original import and trailing
text also match. The submission lexical checks passed.
Source check (`root/submission-check.log`) · Source digest (`root/submission.sha256`)

From /app with Lean v4.33.0-rc1 and the pinned local Mathlib,
`lake build Task` rebuilt both Task.Basic and Task and exited 0.
The build emitted an unused section-variable warning in the
fiber-cardinality helper. Plain `lake build` exited 0 with no
default targets configured. The explicit target build is the
module-level proof verification.
[Explicit target build](root/lake-build-task.log) · Default invocation (`root/lake-build.log`)

The separate audit `lake env lean -j1 /research/root/Audit.lean`
imported the rebuilt Task.Basic, printed the exported theorem's
type, and ran `#print axioms`. It exited 0 and reported exactly
`propext`, `Classical.choice`, and `Quot.sound`. The scripted
audit checked the set against the benchmark allowlist.
Audit source (`root/Audit.lean`) · [Actual export and audit](root/axioms.log)

The first full build exposed a decidability inference mismatch in the
list restriction fiber filter. The repair took the filter predicate's
inferred instance explicitly, and the full rebuild succeeded.
First full-build diagnostics (`root/lake-build-task-first.log`)

## Review scope

Fresh native Codex checkpoint A/B covered the original definitions,
quantifier order, transport, endpoint, sampling constants, and
dependent pair count. The preliminary route review independently
derived the full-agreement table construction. A fresh checkpoint C
examined the final source and development evidence.
[Route review](reviews/route.md) · [A/B receipt](reviews/NATIVE_AB.md) · [C receipt](reviews/NATIVE_C.md)

Cross-family review checkpoints could not be performed within the
allowed Bare environment. The native reviews are same-family
static checks. The official independent verifier runs after handoff.
