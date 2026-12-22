---
type: experiment
node_id: exp:sparse-linear-rank
title: "Sparse linear incidence obstruction"
idea_id: "idea:direct-latin-extraction"
verdict: no
confidence: high
date: ""
hardware: ""
duration: ""
provenance: "/research/SparseProbe.py and /research/sparse-probe.log; exact rational and binary rank and exhaustive finite subgame check."
added: 2026-12-10T07:04:16Z
tags: []
---

# Sparse linear incidence obstruction

**verdict:** `no`  ·  **confidence:** `high`  ·  tests `idea:direct-latin-extraction`

## Metrics
15 vertices; 13 edges; rank 13 over Q and 12 over F2; no Latin subgame of order >= 2.

## Reasoning
A 13-edge linear 3-partite example has full rational rank (no nonconstant integer embedding), but binary rank 12 and an inconsistent target. Its pair projections contain no Latin subgame of order at least two. This rejects direct Latin extraction, not support expansion.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._

