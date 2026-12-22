---
type: experiment
node_id: exp:gaussian-core-first-compile
title: "Narrow Lean check of Gaussian core and step data"
idea_id: "idea:bounded-gaussian-walk"
verdict: partial
confidence: high
date: ""
hardware: ""
duration: ""
provenance: "/research/narrow-core.log"
added: 2026-12-10T07:33:32Z
tags: []
---

# Narrow Lean check of Gaussian core and step data

**verdict:** `partial`  ·  **confidence:** `high`  ·  tests `idea:bounded-gaussian-walk`

## Metrics
Pinned checker reached elaboration. Row algebra and Gaussian interfaces largely accepted; unresolved rewrites and one missing DecidableEq surfaced.

## Reasoning
The probe validates the available interfaces, not the full proof. The recorded tactic failures were patched and are awaiting a second check.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._

