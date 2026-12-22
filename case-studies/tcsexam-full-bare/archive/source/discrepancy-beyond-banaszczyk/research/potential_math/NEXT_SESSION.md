# Potential rounding work recovery

The completed native derivation of O(sqrt k + log n) is PROOF.md. It records the exact normalized Hessian factorization, deterministic maximum step, and all mathematical state inequalities. The weaker direct exponential potential and discarded candidate normalizations are in PROGRESS.md.

Calc: Calculus.lean passed with the pinned Lean binary and focused pinned Mathlib imports. The audit receipt calculus-axioms.log prints propext, Classical.choice and Quot.sound only for the local line derivative test, shifted signed row expansion, whole potential matching, and finite-coordinate energy step. This check did not export the official theorem. If source is merged, omit its scratch imports and enclosing namespace, retaining the local noncomputable section and its options.

Concrete state accounting: Incidence.lean contains generic weighted live incidence, signed-pair, and slack lemmas. AdapterBody.lean uses the root's current /research/scratch/StateDefs.lean and contains exact sdLoad≤3, weighted incidence, held row cardinality ≤3N/16, next signed mass and initial potential. check-adapter.sh assembles local Adapter.lean from the pinned definition layer and the three helper bodies. The exact combination passed (adapter-final.log, exit code 0); adapter-axioms.log records the local declaration audit. The proof driver and its official verification remain root-owned.

Official submission and build are root-owned. The competing covariance fixed point and adaptive normalization analysis were mathematically useful but were eliminated by the two-Frobenius factorization. No external source has been read or invoked.
