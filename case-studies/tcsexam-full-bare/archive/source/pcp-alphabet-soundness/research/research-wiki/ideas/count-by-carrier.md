---
type: idea
node_id: idea:count-by-carrier
title: "Count functions per carrier and exclude large carrier families"
stage: piloted
outcome: positive
added: 2026-12-10T05:34:08Z
based_on: []
target_gaps: []
tags: []
---

# Count functions per carrier and exclude large carrier families

**stage:** `piloted`  ·  **outcome:** `positive`

## Thesis
Center restriction buckets to bound each carrier fiber. Transport to bottom, refine a codimension layer, and use generic sampling to contradict maximality.

## Key risks
Transport at δ=1 needs full agreement rather than density loss. See /research/ROUTE_REPORT.md.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Checked component results

The common transport preserves `n`, `j`, W and all functions. It
replaces the table and removes one dimension of Q at a time, losing
at most q² per dimension. The proof counts all j-planes above a
fixed kernel intersection and injects good lifted planes into the
corresponding recovery fibers. The checked lemma is `transport_table`.
[Transport proof and local check](../../transport/REPORT.md)

For δ=1, a single auxiliary table achieves full bottom agreement
for all representatives by compatibility on intersections. The
sampling contradiction has also been checked independently. All
three helper dependency audits returned the permitted axioms.
[Sampling and endpoint receipt](../../sampling/ROUTE_REVIEW.md)

The fixed-carrier proof uses centered restrictions. Its off-diagonal
correlation bound follows from a graph injection into the zoom.
[Derivation](../../list/PROOF.md)

The per-carrier estimate is kernel-checked under pinned narrow
imports. The helper binds the geometric collision bound to the
actual table labels and includes the vacuous empty-list case.
Local axiom audit (`../../list/slim5.log`)

The complete mathematical argument and constants are in
[PROOF.md](../../PROOF.md). The rebuilt candidate unifies duplicate
subspace dimension and zoom membership lemmas across the modules.


## Final verification

The exact official theorem rebuilt via `lake build Task`. Its
exported type retains the original definition layer and explicit
mathematical assumptions. Its transitive axioms are `propext`,
`Classical.choice`, and `Quot.sound`. The final submission is
the proof in /app/Task/Basic.lean.
[Verification](../../VERIFICATION.md) · [Handoff](../../HANDOFF.md)
