# Active formal assembly

Deadline 2026-12-10 17:31:10.379504 UTC. Current as of 15:58 UTC. Scope is the original Bare inputs and the pinned local Lean/Mathlib. The current self-contained v5 candidate is installed in the official file with the exact original fixed zone, header, and markers.

[Compact replay 3](work/lean_bohr_kernel/complete-caller-3.log) passed with only the three permitted axioms for the scratch copy of the unchanged theorem. The full-import diagnostic run then identified six bare `translate` references that now point explicitly to `BohrGeometry.translate`. The v3 Lake process was cancelled after those errors were found in the parallel replay. The official v5 `lake build Task` is now running at session 77207. Official build log (`work/full_candidate/official-lake-build.log`) · Installed source snapshot (`work/full_candidate/Basic.stage5.lean`)

## Current sequence

1. Connector replay 2 (`work/lean_bohr_kernel/chart-connectors-2.log`) passed and exported `work/lean_bohr_kernel/olean/ChartConnectors.olean`. Every printed support theorem uses only the three permitted axioms. This includes the actual selected degree, normalized raw cuts caller, physical selected-child/prior geometry, both common affordability budgets, and the final perspective factor. The independent raw author is now testing the six exact same-chart cuts against that clean aggregate.
2. The final actual graph replay (`work/local_profile_sift/ActualGraphProofBundle-latest-check.log`) passed and exported `work/local_profile_sift/olean/ActualGraphProofBundle.olean` with the three permitted axioms. The previous right-orientation transport now uses explicit equalities of the row law, active sum law, and actual retained kernel. The root caller replays its source after the shared ChartBohrCuts section to avoid importing duplicate declarations from both bundles.
3. The raw author independently checked the six edges in SelectedRawCuts.lean (`work/lean_terminal/SelectedRawCuts.lean`). The root exact caller's first replay (`work/lean_bohr_kernel/complete-caller-1.log`) had local literal, cast, and definitional-exposure errors. The repaired compact replay (`work/lean_bohr_kernel/complete-caller-2.log`) is live at session 97298 with line map (`work/lean_bohr_kernel/complete-caller-2-map.tsv`). It loads the checked connector aggregate and replays the graph, all six actual cuts, terminal exclusion, uniform upper bound, and exact-header scratch proof.
4. The 157-module new snapshot (`work/full_candidate/Basic.final-candidate.lean`) passes the static fixed-prefix, header, checkpoint, and banned-command checks. Its source digest is `63a48f14c41279840e49b490ab8d271d5f15e0ebb459b08fc764edfc8aafb720`. The staging author is running the monolithic scratch check (`work/global_parameter_join/full-replay-final/Basic.lean`) with the actual official import list and a scratch-only axiom print. The source manifest (`work/full_candidate/Basic.final-candidate.manifest.json`) maps full diagnostics to the individual helper sources. Re-stage after any source changes.
5. Only once the unchanged theorem has a complete pinned proof, install the staged self-contained source into `/app/Task/Basic.lean`. Run real `lake build Task` from `/app` and separately print `#check CornersQuasipoly.corners_quasipoly_bound` and `#print axioms CornersQuasipoly.corners_quasipoly_bound` after `import Task.Basic`. Keep logs under `work/full_candidate`. Run `audit_submission.py` with the official file and its axiom log. Return PROOF_READY only after all three pass. The independent official verifier begins after final handoff.

Compact replay 2 (`work/lean_bohr_kernel/complete-caller-2.log`) returned exactly one remaining cutoff literal mismatch. The `norm_num` call now unfolds `rawCutTolerance` in addition to the two local abbreviations. [Compact replay 3](work/lean_bohr_kernel/complete-caller-3.log) verified the repair. The later installed staged version (`work/full_candidate/Basic.stage5.lean`) includes all six qualifications identified by the full `Mathlib` replay, has SHA-256 `49d7192b7cdffeea57d8675d2f549596f621016171c240438f3a5098a979925e`, and passes the static surface check.

## Commands

From /app, the checked narrow replay uses:

```bash
lake env bash -c '
  trial_src=/research/work/lean_bohr_kernel
  export LEAN_PATH=$trial_src/compatible/olean:$trial_src/olean:/research/work/lean_bohr_geometry/olean:/research/work/lean_soft_objective/olean:/research/work/local_profile_sift/olean:/research/work/lean_graph_moments:/research/work/lean_graph_budget/olean:/research/work/lean_marginal_repair/olean:/research/work/lean_near_stationarity/olean:/research/work/global_parameter_join/olean:$LEAN_PATH
  python3 /research/work/lean_terminal/merge_final_caller.py
  cp "$trial_src/complete-caller-map.tsv" "$trial_src/complete-caller-1-map.tsv"
  lean -j 1 -R "$trial_src" -o "$trial_src/olean/CompleteCaller.olean" "$trial_src/CompleteCaller.lean" > "$trial_src/complete-caller-1.log" 2>&1
'
```

Stage the full exact source under research only until full verification:

```bash
python3 /research/work/global_parameter_join/stage_lean.py /research/work/full_candidate/FinalRoot.lean \
  --proof /research/work/full_candidate/checkpoint.fragment \
  -o /research/work/full_candidate/Basic.final-candidate.lean
```

The directory retains the first exact snapshot and the staged smoke. No external papers, solution artifacts, or prior model work entered the derivation. The two independent math review receipts are [growth order](reviews/growth_order_review.md) and [top assembly](reviews/terminal_assembly_review.md). A staged smoke was stopped for severe concurrent cold-import contention, not because of a Lean diagnostic.
