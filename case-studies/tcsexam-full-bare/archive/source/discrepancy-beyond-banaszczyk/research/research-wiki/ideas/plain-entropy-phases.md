---
type: idea
node_id: idea:plain-entropy-phases
title: "Plain entropy partial coloring"
stage: archived
outcome: negative
added: 2026-12-10T06:16:13Z
based_on: []
target_gaps: []
tags: []
---

# Plain entropy partial coloring

**stage:** `archived`  ·  **outcome:** `negative`

## Thesis
Constant-cost global halving leaves a logarithmic accumulation if a row keeps comparable support through several phases.

## Key risks
A large entropy fiber can fix every coordinate of a prescribed small row, so fiber cardinality alone does not certify rowwise progress.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Exact failure of the local progress inference

For a prescribed set S of r coordinates, the sign family that fixes all coordinates of S has size 2^(n−r) and every pair agrees on all of S. If r≤δ n, its size meets the global fiber-size lower bound 2^((1−δ)n), yet it supplies zero progress on S. This refutes an inference from cardinality alone, while leaving other partial-coloring approaches open. See /research/entropy_math/ROUTE.md and /research/walk_math/NOTES.md for the additional attempted mechanisms.
