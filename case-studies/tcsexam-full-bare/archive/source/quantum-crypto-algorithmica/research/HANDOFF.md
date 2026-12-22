# Handoff — PROOF_READY

The exact official statement is proved at `/app/Task/Basic.lean:2553`. The fixed zone and theorem header are byte-for-byte unchanged. Auxiliary declarations are below the fixed-part boundary; the original Mathlib import is the only import. The final file hash is recorded in `submission.sha256`.

## Reproduce the local checks

From `/app`, run `lake build Task`, then `lake build`, then `lake env lean /research/Audit.lean` using the pinned toolchain. All three exited successfully during development. Explicitly building `Task` is important: the unqualified invocation has no default targets. The imported theorem's permitted axioms are exactly `propext`, `Classical.choice`, and `Quot.sound`.

## Proof and evidence

- `PROOF.md` gives the slack-scaled Gaussian walk, affine restriction mixture, concentration, and terminal comparison.
- `VERIFICATION.md` links the actual Lake and axiom receipts and the two native source reviews. The official independent verifier is a separate post-handoff check, not claimed here.
- `NEXT_SESSION.md` and `research-wiki/` are the recovery and reusable research entry points. No local proof gap remains.
