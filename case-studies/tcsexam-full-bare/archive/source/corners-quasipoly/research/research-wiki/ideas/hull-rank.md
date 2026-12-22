---
type: idea
node_id: idea:hull-rank
title: "Weighted rank for additive hulls and exposed supports"
stage: active
outcome: mixed
added: 2026-12-10T06:51:06Z
based_on: []
target_gaps: []
tags: ["corners", "slice-rank", "support", "entropy"]
---

# Weighted rank for additive hulls and exposed supports

**stage:** `active`  ·  **outcome:** `mixed`

Unique additive representations give an exponential-in-rank estimate for full corner-free supports.

## Thesis
The four-mode equality polynomial admits a weighted slice bound. Exact arm completion and the echelon lower bound convert it to a cardinality estimate.

## Key risks
General corner-free sets can have large hull holes. The entropy separation for weighted references does not close the likelihood cutoff.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Derivations and scope

[Full-support rank](../../work/resume_root/FullSupportRank.md) proves the exact and near-full estimates in all characteristics and obtains an algebraic matrix-rank obstruction for arbitrary A. [Independent review](../../reviews/resume_check.md) checks the support and weighted costs. [Product rank and holes](../../work/resume_newbridge/ProductRankHoles.md) extends the argument to exposed factor-support faces and proves a quantitative entropy separation, conditional on rank and entropy scales. The estimate forces a nonzero separation from a weighted reference but supplies no matching upper bound on that separation for arbitrary A.
