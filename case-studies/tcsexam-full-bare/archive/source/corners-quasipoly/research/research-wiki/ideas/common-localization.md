---
type: idea
node_id: idea:common-localization
title: "Weighted localization with matching marginals"
stage: active
outcome: mixed
added: 2026-12-10T06:16:30Z
based_on: []
target_gaps: []
tags: ["corners", "localization", "entropy"]
---

# Weighted localization with matching marginals

**stage:** `active`  ·  **outcome:** `mixed`

Weighted optimization gives one compatible coset choice from a marginal density increase.

## Thesis
Optimize F with a common weighted reference denominator; stationary A and reference laws have matching marginals.

## Key risks
Conditional factor repair and bounded-reference graph transfer leave circular cut-scale dependence; no theta-independent likelihood bound.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Proofs and precise gaps

[WeightedLocality.md](../../work/WeightedLocality.md) proves the stationary, entropy and exact subgroup identities. The [Bohr averaging argument](../../work/density/weighted-localization.md), [conditional factor repair](../../work/density/reference-factor-repair.md), and [conditional relative transfer](../../work/relative_probe/conditional-transfer.md) are the current intermediate results. The [mixing obstruction](../../work/relative_probe/mixing-obstruction.md) shows that good rectangle mixing and optimization can coexist with a large typical pair likelihood. It does not impose corner-freeness. [ReferenceGrid.md](../../work/ReferenceGrid.md) gives a strong upper-support premise that addresses raw-grid spikes, while the [global review B](../../reviews/global_b.md) disproves the weaker premise based on uncut autocorrelation and small trims.

The [independent weighted review](../../reviews/weighted_review.md) verifies the conditional factor repair and confirms a true-optimum high-likelihood obstruction. Its construction contains corners. The [analytic author handoff](../../work/density/RETURN.md) records the same remaining likelihood gate and the precise scope of the nested Bohr issue.
