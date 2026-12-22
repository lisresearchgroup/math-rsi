# Final native source-alignment review — checkpoint C

Status: **provisional native same-family review**. This is a fresh, independently scoped source review within the same model family, not an independent proof assistant execution or an external mathematical certification. No unresolved source-alignment objection was found in the scope below. Exact installed-file Lake completion and exact exported-theorem audit were still pending/unobserved when this receipt was written; the root agent is monitoring them separately.

## Inputs, scope, and execution

I read `/inbox/instruction.md` and `/inbox/deadline.txt` (deadline `2026-12-10T17:31:10.379504+00:00`), the complete supplied `/research/work/Basic.original.lean`, and the installed `/app/Task/Basic.lean` at SHA-256 `49d7192b7cdffeea57d8675d2f549596f621016171c240438f3a5098a979925e`.

My actual primary mathematical/source scope was:

- Complete helper source bodies of `/research/work/lean_terminal/GraphClosure.lean`, `TerminalExclusion.lean`, `InheritedAccounting.lean`, `TrialResult.lean`, and `/research/work/full_candidate/OfficialBridge.lean`.
- The installed final chain, primarily lines 27379–27947, including the actual final theorem and checkpoint call. I directly read installed lines 27200–27780 and the final 120 lines; the complete bridge helper body was read and mechanically matched to the installed source as described below.
- Complete supporting helper sources `TrialAllocation.lean`, `ComplexityAccounting.lean`, and `ThresholdStretch.lean`, plus installed definitions and proofs around lines 8410–8566 (`Optimized`, `Affordable`, `IsTerminal`, initial/terminal chart existence) and 19605–19645 (the universal degree-order lower bound and fixed inequalities). The installed preceding graph endpoint and `actual_terminal_marginals` were also read in lines 27200–27378.
- Source-level matching, not mathematical rereview of all 27,947 installed lines. After removing only `import ...` and `#print axioms ...` lines from each helper, its entire remaining trimmed body is an exact substring of the installed file: GraphClosure starts at 27382; TerminalExclusion 27495; InheritedAccounting 27602; TrialResult 27681; TrialAllocation 23895; ComplexityAccounting 8561; ThresholdStretch 8682; OfficialBridge 27770. Thus the empty later wrapper for ThresholdStretch does not remove its theorem: the actual body is already installed earlier.

I used only trial inputs/source/logs and mathematical reasoning. I ran lightweight shell reads, SHA-256, line searches, and Python source comparisons; `rg` was unavailable. Some broad `find`/`grep` reads reported allocation failure and were replaced by bounded reads or a lightweight Python line scan. Those failures were not Lean failures. I launched **no Lean, Lake, official verifier, external reviewer, Internet request, or heavy computation**, changed no framework or official proof source, and did not consult other model trajectories or prior review reports.

A delegated read-only native same-family subreview checked the six translation qualification sites, fixed prefix, theorem declaration, marker preservation, sole import, and restricted tokens. Its result is identified separately below; its work likewise launched no Lean/build/verifier. It is supporting source evidence, not a second independent-family review.

## Exact statement and final calls

The requested theorem is the literal original `CornersQuasipoly.corners_quasipoly_bound`: one universal positive real constant `c`, followed by arbitrary `G : Type` with `[Fintype G] [AddCommGroup G] [DecidableEq G]`, arbitrary `A : Finset (G × G)`, and only `CornersQuasipoly.CornerFree A` as its mathematical hypothesis; the conclusion has exponent `(1 / 600 : ℝ)` and the original cardinality/logarithm expression. The supplied corner-free predicate remains the original three-point predicate.

The delegated byte checks found the 767-byte prefix above the fixed-part marker identical to the supplied original; the full theorem declaration through `CHECKPOINT ... BEGIN` is identical; the checkpoint-marker list is identical. The sole installed import is line 12, `import Mathlib`. Its raw and comment/string-stripped restricted-token scans found none of the forbidden constructs.

The final proof calls only:

```lean
obtain ⟨K, hK, h⟩ := CornersResearch.exists_quasipoly_log_threshold
exact CornersResearch.quasipoly_of_log_threshold K hK h
```

There is no added final caller input supplying a graph certificate, arbitrary budget, large-order condition, a nontrivial-group restriction, or a preselected chart. The helper bodies matched above supply the relevant internal data. The original namespace closes at line 26; the final helper namespace and wrapper section visibly close before the empty FinalRoot wrapper and final `CornersQuasipoly` namespace.

## Data and constant trace

1. `exists_quasipoly_log_threshold` chooses `k₀` from `exists_degree_order_lower_bound`, then `T : TrialAllocation k₀`, **before introducing G, A, or η**. `TrialAllocation` contains only real numerical rates and uniform rank/precision certificates; its existence lemma is proved without group/set parameters. With `D = windowDebtRate T.precisionRate T.logCap T.ambientRank`, `L = graphSumRate + (stepCoefficient+1)*(T.rankRate+1+D)`, and `K₀ = L + 2*L*log 11 + 2*L^2`, it chooses `K = K₀*3^600 > 0` before arbitrary group/data. The threshold bound is therefore uniform in G, A, and η.
2. For arbitrary admissible G, A, η, the source sets `a = 1+log(1/η)`, `n = card G`, `δ = card A/n²`. Positivity of η and its density inequality establish nonemptiness of A and positive δ; `a ≥ 1` follows from η ≤ 1/2. `exists_soft_regime`, iteration-step choice, and `T.ranks.allocate` instantiate the regime, number of steps, and rank step for this a. The number of iterations is bounded by `stepCoefficient*a^4`; the rank/debt steps have the specified `a^70` bounds. The precision is the concrete `T.ε a = exp(-(T.precisionRate*a^14))`.
3. `log_bound_given_inherited_exclusion` calls `exists_terminal_chart` for this same A/par/ε and obtains terminal S, score at least the original density on the log scale, and accumulated rank/debt bounds. Its exclusion callback keeps the same A, par, ε, and S. The callback derives `exp(1-a) ≤ S.score` from density and score, then calls `T.small_inherited_sum R S hA hterm hR haff hSl hk₀`. All of that lemma's explicit hypotheses are supplied. The callback's `hdebt` is unused because this exclusion lemma does not require it; it is retained in the accounting that bounds the inherited chart's debt.
4. `small_inherited_sum` constructs the inheritance family using `T.parent_cost`; chooses a jitter power satisfying the universal k₀ threshold; derives the degree budget from `T.degree_budget`; selects a physical inheritance H for the **same** terminal S; and returns **H.C** with `H.affordable`. In the negation of its small-sum conclusion it derives `hSumLarge` for **H.C.chart.V**. The pivot family is constructed for S.geometry and **H.C**, using the combined parent/pivot debt budget and the matching frequency and width identities. `allowX`, `allowY`, `allowP` come from `T.raw_budget`, with concrete scale lower bounds. `H.raw_cuts Piv ...` supplies all six cuts for this H/Piv, and `H.graph_contradiction ...` receives this same H/Piv, original hA, terminal comparison, precision equality (`le_rfl`), fixed precision-rate bound, large-sum inequality, and cuts.
5. `graph_contradiction` aliases C = H.C, D = C.chart, N = C.N, u = H.u, v = H.v, and U = D.degreeGood u v N degreeTolerance. It derives the degree data, screens, cap, shell, marginal budgets, and moment budget for those objects. Its call to `actual_terminal_marginals` uses H.prior_u/H.prior_v, H.affordable/H.near and the four H/Piv cut fields; its call to `actual_terminal_graph_contradiction` uses the same S/Piv, original `hA`, same U/u/v/N data, both pivot cut fields, and the derived moment budget. No unrelated chart or free-standing assumed graph data is inserted at this interface.
6. The inherited accounting pays **both** the terminal chart's accumulated costs and the additional affordable inherited step: its combined rate is `K₃+(K₀+1)*(K₁+K₂)`. In TrialResult these specialize to `graphSumRate`, `stepCoefficient`, `T.rankRate+1`, and D, producing exactly L. `log_bound_of_terminal_chart` then yields the `a^148` bound. `log_density_threshold_stretch` is instantiated with δ=η, converting it to `3^600*log(1/η)^600`; this agrees with the selected K.

## The final real-analysis bridge

`quasipoly_of_log_threshold` chooses `p = 1/600` and `c = 1/(2*K^p) > 0` **before** introducing G and A. It derives card G > 0 from the group structure. The card-G=1 branch uses the trivial cardinality bound and log 1=0; the empty-set branch uses nonnegativity. In a nontrivial group, it defines α=card A/n² and η=min(α,1/2), so the threshold is used only with its valid density and positivity hypotheses.

For α≤1/2 the threshold gives the needed logarithmic density estimate directly. For α>1/2, the separate proved `absGap` supplies α≤2/3 using a nonzero group element and two injective translates of A; the original corner-free hypothesis establishes the requisite disjointness. The comparison `log 2/2 ≤ log(3/2)` supplies the high-density slack. The exponent manipulation uses nonnegative logarithms and positive K, and returns the precise original exponential bound. Nontriviality is derived only inside the branch where it is available, not added to the theorem.

## Six `BohrGeometry.translate` qualifications

The supporting subreview found six qualification sites (eight textual occurrences because each of the two `hset` equalities contains the name twice). All select the intended finite-set translation `B.map (Equiv.addLeft z).toEmbedding`; the four unfolding sites and two `hset` sites match their current helper-source terms. This removes full-import name ambiguity without changing the mathematical translate.

| Installed lines | Corresponding helper lines | Source meaning checked |
| --- | --- | --- |
| 14861–14862 | StructuralBundle.lean 495–496 | `univ.filter (· ∈ translate w B) = translate w B` |
| 14887–14888 | StructuralBundle.lean 521–522 | The corresponding filter identity for D |
| 18768 | InheritedCenterTransport.lean 104 | Sum over H at w+x becomes sum over translate w H |
| 18838 | PriorSpreadTransport.lean 34 | `shiftedAvg` equals the translated-window sum divided by H.card |
| 20636 | ChartBohrCuts.lean 67 | Window translation by w+x |
| 22733 | ActualDegreeBundle.lean 728 | Jitter-label translation by a+t |

The definition is at installed lines 1266–1267 / BohrGeometry.lean 141–142; its membership law is `x ∈ translate z B ↔ x-z ∈ B`. The delegated primary scope was the installed beginning and definition layer; these six sites and surrounding statements/proof steps; corresponding portions of the five helper files; the BohrGeometry translation definition, membership and cardinality lemmas; exact original-statement comparison; and whole-file digest/lexical scans. No additional hypothesis or translation-sign change was found. The subreview did not claim review of every auxiliary proof or the top-level chain, and read no execution logs.

## Execution evidence and remaining limits

I read the tail of `/research/work/lean_bohr_kernel/complete-caller-3.log` **as an existing log**, not as an execution of mine. It reports the expected three axioms `[propext, Classical.choice, Quot.sound]` for `PhysicalInheritance.raw_cuts`, `PhysicalInheritance.graph_contradiction`, `TrialAllocation.small_inherited_sum`, `exists_quasipoly_log_threshold`, and `CornersQuasipoly.scratch_corners_quasipoly_bound`, along with ordinary warnings. The task identifies that final scratch statement as the successful same-statement audit. I do not upgrade it to an exact installed-file audit.

At my file/log observation, `/research/work/full_candidate/official-lake-build.log` and `official-audit-final.log` were both zero bytes. `/app/.lake/build/lib/lean/Task/Basic.olean` existed at 47,001,528 bytes (mtime displayed Dec 10 16:18), consistent with the root's report that the real Lake run had emitted the module and was generating its reference index. Artifact existence alone does not establish a successful process exit, exact export identity, or absence of extra theorem hypotheses. I did not load that artifact or wait for those processes.

**Outstanding evidence, not a source objection:** successful completion status for the exact installed-file `lake build Task`; the exact exported theorem statement/axiom audit against that output; and whatever final evidence accounting the root requires. This receipt establishes the bounded source-alignment findings above and an existing scratch-log observation only. It does not claim full manual mathematical rereview of the complete proof, independent-family review, completed exact Lake validation, or official-verifier success.
