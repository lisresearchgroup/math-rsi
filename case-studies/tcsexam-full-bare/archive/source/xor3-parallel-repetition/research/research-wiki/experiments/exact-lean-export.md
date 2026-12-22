---
type: experiment
node_id: exp:exact-lean-export
title: "Exact pinned Lean export check"
idea_id: "idea:star-closure"
verdict: yes
confidence: high
date: "2026-12-10"
hardware: ""
duration: ""
provenance: "/research/VERIFICATION.md, final-lake-build.log, final-axioms.log, and submission.sha256."
added: 2026-12-10T07:40:42Z
tags: []
---

# Exact pinned Lean export check

**verdict:** `yes`  ·  **confidence:** `high`  ·  tests `idea:star-closure`

## Metrics
Successful Lake build; matching protected zones; three allowed axioms.

## Reasoning
The exact Bare theorem passes the pinned Lake build with its original fixed zone, header, and markers. The transitive export audit prints only propext, Classical.choice, Quot.sound. This is a development check; the official independent verifier runs downstream.

## Connections
_Edges are recorded in `graph/edges.jsonl`; summarize here for human readers._

