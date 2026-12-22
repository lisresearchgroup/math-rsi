---
type: idea
node_id: idea:ordered-tensor
title: "Ordinary slice rank of corner tensors"
stage: archived
outcome: negative
added: 2026-12-10T06:16:30Z
based_on: []
target_gaps: []
tags: ["corners", "slice-rank"]
---

# Ordinary slice rank of corner tensors

**stage:** `archived`  ·  **outcome:** `negative`

Every weighted ordered corner tensor with its full diagonal has maximum slice rank.

## Thesis
The additive labels yield injective integer weights of total zero, and common echelon pivots isolate a nonzero diagonal term.

## Key risks
The argument for ordered support does not include arbitrary cyclic symmetrizations.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Proof and scope

[RankObstruction.md](../../work/RankObstruction.md) handles arbitrary base-dependent weights and masks on ordered corners. The unordered polynomial minimum degree calculation in exponent two is in the same note. [Global review A](../../reviews/global_a.md) checked these arguments in their stated scope.
