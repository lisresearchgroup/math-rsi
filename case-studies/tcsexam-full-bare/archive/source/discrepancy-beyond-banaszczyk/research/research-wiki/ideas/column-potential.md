---
type: idea
node_id: idea:column-potential
title: "Row scales and a column potential"
stage: proposed
outcome: pending
added: 2026-12-10T05:46:41Z
based_on: []
target_gaps: []
tags: []
---

# Row scales and a column potential

**stage:** `proposed`  ·  **outcome:** `pending`

## Thesis
Use signed exponential row terms and a weighted Frobenius factorization to obtain a descending cube-face direction.

## Key risks
Formal integration of scale resets, matrix factors, and compact rounding phase is pending.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._


## Current evidence

The mathematical candidate is in /research/PROOF_DRAFT.md. A fresh native A/B reviewer found the need to justify the large-row count explicitly. The implementation uses the direct weighted alternative: each held row has weight times active size at least 16k, and the weighted incidence total is at most 3k times the live count. This suffices for the codimension estimate. See /research/reviews/native-A-B.md.

The Frobenius dimension bound, scalar calculus, compact phase, state transitions, and incidence adapters have passed their focused Lean builds. The official target still needs end-to-end build and axiom verification.

## Final result

The complete Lean implementation is /app/Task/Basic.lean. The fixed-zone check, real Lake build, and exported type and permitted-axiom audit passed on the same exact source. Mathematical handoff and evidence are in /research/HANDOFF.md and /research/VERIFICATION.md. This is local formal evidence. The official independent verifier follows handoff.
