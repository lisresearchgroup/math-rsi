# Uniform sifter parameters

`CornersResearch.InstalledChart.exists_uniform_sift_bounds` takes the fixed degree multiplier `n`, the two fixed errors `δDegree` and `β`, and the prior coefficients `Kk`, `Kd`, `Kr`, and `Ksteps`. It chooses `D`, `B`, and `K = (Ksteps + 1) * (B + 1)` uniformly in `a ≥ 1`.

- `degree` applies to `momentSoftCap R (n*k+1)`. The logarithm is bounded by `D*a^8` and the rank by `B*a^40`. `degree_for_width` raises these to the common exponents 14 and 70.
- `raw` applies to `positiveSoftCap R β`. The logarithm is bounded by `D*a^14` and the rank at `β/128` by `B*a^70`.
- `allocate` uses `Nat.ceil (B*a^70)` for `rankStep`. It provides the common rank increment bound, the coefficient `B+1` for terminal accounting, and the rank bound after `steps+1` charges. `width_ranks` obtains the same fixed `K` for a parent and one proposed test output from the bounds passed by the terminal callback.

`exists_uniform_sift_rank_and_precision` first obtains the rank package and then chooses `C` for `ε = exp (-(C*a^14))`. For the parent screen use `Kshell = shellExponent + 45000` and `cShell = softCoefficient * screenTolerance / 16`. Its `shell` bound agrees with the actual `par.θ * screenTolerance / 16` after `SoftRegime.theta_eq`. For the degree boundaries use a coefficient `Kprior` bounding the actual inherited prior cap `A` by `exp (Kprior*a^4)`, and take `cBoundary ≤ min τ (1-chartDegreeBase n) / 5`. The `boundary` bound and `degree_boundary_errors` give the three premises of `inherited_degree_moment_of_raw_bounds` when the shell count is bounded by `2*ε*h`. Both sifter precision bounds consume the exact cap estimates obtained from the rank package.

Choose a chart debt coefficient after `C` and `K`. It can use `synthesize_sift_budget`, which takes this fixed `K` for the rank of the screened family and each proposed sift output.

For replay, run the following in `/app` using the pinned Lake environment.

```sh
lake env bash -c '
  work=/research/work/global_parameter_join
  export LEAN_PATH=$work/olean:/research/work/lean_bohr_kernel/olean:/research/work/lean_bohr_geometry/olean:/research/work/lean_soft_objective/olean:/research/work/local_profile_sift/olean:/research/work/lean_graph_moments:/research/work/lean_graph_budget/olean:/research/work/lean_marginal_repair/olean:$LEAN_PATH
  lean -j 1 --root="$work" -o "$work/olean/GlobalSiftRank.olean" "$work/GlobalSiftRank.lean" &&
  lean -j 1 --root="$work" -o "$work/olean/GlobalSiftPrecision.olean" "$work/GlobalSiftPrecision.lean"
'
```

## Staging a proof in the official source layout

```sh
python3 /research/work/global_parameter_join/stage_lean.py ROOT.lean \
  --output /research/work/global_parameter_join/staged-final/Basic.lean
```

`ROOT.lean` can be a path under `/research` or a module name. The script follows local imports, preferring the compatible `ChartArrayBundle`, and records the chosen source paths, hashes, and line mappings in `Basic.manifest.json`. `--source MODULE=PATH` resolves a source ambiguity. Identical declarations from an aggregate and its individual modules are collapsed in dependency order when their variable contexts agree. For a conflicting declaration, `--prefer-decl DECL=MODULE` records the choice after manual review. Prefer the earlier dependency when later declarations already refer to it.

The script writes only under `/research`. The official prefix, theorem header, checkpoint markers, and default checkpoint body are copied directly from `/app/Task/Basic.lean`. Add `--proof /research/.../proof.fragment` to replace the checkpoint body with a ready-to-paste Lean proof containing its intended indentation. Local imports and scratch diagnostics are removed. An outer section isolates the options, open scopes, and variables of each input module. The fixed import supplies Mathlib and the fixed definition supplies `CornerFree`.

The staging smoke root imports the compatible array bundle, its individual counting module, both fixed-source import routes, and the two sifter parameter modules. It adds a theorem that consumes `quasipoly_of_log_threshold` on its actual type. The default stage keeps the official checkpoint open.

## Full v2 development replay

The replay used Lean 4.33.0-rc1 via Lake in `/app`. The v2 stage `Basic.final-candidate.lean` had SHA-256 `63a48f14c41279840e49b490ab8d271d5f15e0ebb459b08fc764edfc8aafb720`. The preserved input Basic.lean (`full-replay-final/Basic.lean`) contains those exact bytes followed by `#print axioms CornersQuasipoly.corners_quasipoly_bound`. Its SHA-256 is `305342c5d3ef33b423e6497be17c4302e1f9d5ccefaf96434493c4dc1525918f`.

```sh
cd /app
replay_dir=/research/work/global_parameter_join/full-replay-final
lake env lean -j 1 --root="$replay_dir" "$replay_dir/Basic.lean"
```

The run started at 15:34:12.360875150 UTC and finished at 16:04:26.511937229 UTC with exit code 1. It reached the final axiom query, which printed `[propext, sorryAx, Classical.choice, Quot.sound]` for v2. The log contains seven independent diagnostics and six follow-on messages from the failed proof bodies. Command status (`full-replay-final/replay-status.txt`) · Raw diagnostics (`full-replay-final/lean-check.log`) · Mapped diagnostics (`full-replay-final/mapped-errors.log`) · Source manifest (`full-replay-final/Basic.manifest.json`)

| Staged line | Original source | Independent diagnostic |
|---|---|---|
| 14861 | `StructuralBundle.lean:495` | Ambiguous `translate` in the left `hset` |
| 14885 | `StructuralBundle.lean:519` | Ambiguous `translate` in the right `hset` |
| 18764 | `InheritedCenterTransport.lean:104` | Ambiguous `translate` in a rewrite |
| 18834 | `PriorSpreadTransport.lean:34` | Ambiguous `translate` in a rewrite |
| 20632 | `ChartBohrCuts.lean:67` | Ambiguous `translate` in a rewrite |
| 22729 | `ActualDegreeBundle.lean:728` | Ambiguous `translate` in a rewrite from `InheritedDegreeLink.lean:62` |
| 27463 | `GraphClosure.lean:91` | Raw-cut tolerance needed unfolding in the v2 comparison |

The six ambiguities arise because the fixed `import Mathlib` exposes Mathlib's root `translate` alongside `BohrGeometry.translate`. These are diagnostics from the older development snapshot. The compact v3 theorem and uniform threshold print only `[propext, Classical.choice, Quot.sound]`. The installed `Basic.stage5.lean` and `/app/Task/Basic.lean` both have SHA-256 `49d7192b7cdffeea57d8675d2f549596f621016171c240438f3a5098a979925e`. They contain the v3 cutoff correction and all six qualifications. The root owns the exact official Lake build and its axiom audit. [Compact v3 receipt](../lean_bohr_kernel/complete-caller-3.log)
