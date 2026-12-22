---
type: idea
node_id: idea:graph-moments
title: "Graph moment density increment"
stage: active
outcome: mixed
added: 2026-12-10T05:37:51Z
based_on: []
target_gaps: []
tags: ["corners", "graph-moments"]
---

# Graph moment density increment

**stage:** `active`  ·  **outcome:** `mixed`

High self-codegree moments give an unconditional product increment in one projection.

## Thesis
A centered high even cross moment forces a large nonnegative self moment, which yields a product density increment.

## Key risks
The arithmetic support and logarithmic losses are uncontrolled under iteration.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Proof and open interfaces

See [GraphIncrement.md](../../work/GraphIncrement.md) for the derived finite moment argument, its relative-support identity, and the two specific missing bounds. See [route round 1](../../reviews/route_round1.md) for the independent review of graph provenance, threshold conversion, and ordinary slice-rank obstruction.

The direct chart candidate now has a pinned finite graph-moment gate and an exact numerical budget. Its retained witness mass is at least `1/2`, its even moment order is quadratic in the log density, and the graph cutoff has log cost of degree seven. The aggregate Lean declarations passed the permitted-axiom audit. The shared terminal-chart selection and both sifter scopes still have to supply the actual hypotheses on one chart. [Numerical recipe](../../work/lean_graph_budget/README.md) · Audit (`../../work/lean_graph_budget/audit.log`)
