---
type: idea
node_id: idea:log-threshold
title: "Exact threshold conversion and checked Lean auxiliaries"
stage: active
outcome: mixed
added: 2026-12-10T06:16:30Z
based_on: []
target_gaps: []
tags: ["corners", "lean", "threshold"]
---

# Exact threshold conversion and checked Lean auxiliaries

**stage:** `active`  ·  **outcome:** `mixed`

The exact 1/600 statement follows from an explicit uniform log threshold; the bridge is checked.

## Thesis
Handle n=1 and empty A, use the sharp two-thirds gap at large density, and take nonnegative real powers.

## Key risks
The log threshold is still an unproved input.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Verification evidence

Threshold.lean (`../../work/Threshold.lean`) is the Lean-checked bridge including the finite-size gap. Subgroup.lean (`../../work/Subgroup.lean`) proves density transfer by averaging translated quotient fibers. [VERIFICATION.md](../../VERIFICATION.md) separates the scope of these checks from the original export.
