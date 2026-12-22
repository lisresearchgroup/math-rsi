---
type: idea
node_id: idea:correction-chain-lifting
title: "Correction chains and two-query lifting"
stage: piloted
outcome: positive
added: 2026-12-10T06:29:09Z
based_on: []
target_gaps: []
tags: []
---

# Correction chains and two-query lifting

**stage:** `piloted`  ·  **outcome:** `positive`

Encode endpoint differences of labeled correction walks as independent colors.

## Thesis
A common mixture of uniform-prefix and uniform-start suffix path laws
bounds the endpoint likelihood ratios needed for a finite two-query lift.

## Key risks
The terminal and the correlation of walk choices can concentrate marginal degrees.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Established derivation and implementation

The lift uses r ordered tuple layers and a marked terminal on the right. The
matching handoff uses a common right reference obtained by mixing uniform
prefixes and uniform-start suffix walks. This resolves the earlier possible
large collision when the side coordinate and terminal both coincide.

The in-layer product score is bounded by 1+(n/ℓ)[equal sides]. In the mixed
right moment, the constant term is compared to the uniform-start suffix density
of one factor. The equal-side term is controlled by row injectivity and recurses.
The ratio moments are small enough to discard overloaded fibers and construct
disjoint reference-copy matchings. This avoids any pair-incidence assumption.

Evidence: [full mathematical draft](../../PROOF_DRAFT.md),
checked abstract moment module (`../../work/chains/ChainMoments.lean`),
[rounding and trimming receipts](../../work/rank/BUILD_RECEIPTS.md),
original normalization and arithmetic (`../../work/formal_base/ExactCore.lean`),
[native candidate review](../../.aris/traces/native-candidate-review.md).
The installed theorem built and its transitive axioms passed the local audit.
[Verification](../../VERIFICATION.md) · [Handoff](../../HANDOFF.md).
