# Formal specification

Sole target: `ForrWalk.forrelation_pseudorandom` in `/app/Task/Basic.lean`, unchanged header, only packaged `gaussianFoolingProp` and `gaussianTailProp`. For each `n ≥ 1`, uniform independent first signs and clipped normalized Walsh linear biases for the second signs, all restrictions have `L₁,₂ ≤ t`, bound with one constant times `max t 1 * log(2^n) / sqrt(2^n)`.

Bare: the official Lean/input files, independent reasoning, and pinned local Mathlib only. No external source survey. `Basic.original.lean` is an exact baseline snapshot. No auxiliary imports or scratch declarations in the submitted proof; splice only completed dependencies below the fixed part. Independent verifier is later, not a development check.

Acceptance: `/app` `lake build`, unchanged fixed prefix and theorem header, no banned constructs, and scratch `#print axioms ForrWalk.forrelation_pseudorandom` reporting only standard permitted axioms. Deadline UTC 2026-12-10T19:09:03.992612+00:00.
