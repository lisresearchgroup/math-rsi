---
type: idea
node_id: idea:role-symmetry
title: "Tagged role symmetry"
stage: piloted
outcome: mixed
added: 2026-12-10T07:36:24Z
based_on: []
target_gaps: ["gap:G1"]
tags: []
---

# Tagged role symmetry

**stage:** `piloted`  ·  **outcome:** `mixed`

Bounded tag lift preserves corner-freeness and symmetrizes all three additive roles

## Thesis
Three distinct tags summing to zero let all six role permutations share a corner-free support. The density changes by a constant factor. Binary lifts give a selected-plane graph with external-coset separation.

## Key risks
The structural constraints alone do not provide density decay, and the tags still allow unequal weights on role classes.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Evidence

[Mathematical reduction](../../work/accel_root/RoleSymmetry.md) · Checked Lean (`../../work/accel_root/RoleSymmetry.lean`) · Direct audit (`../../work/accel_root/role-symmetry-audit.log`)
