# Derivation Package

This two-chain exploration is superseded by the one-chain argument in `ONE_CHAIN_PROOF.md`, whose moment bounds are formalized in `ChainMoments.lean`. This document records the co-degree obstruction found along the original route.

## Target

Derive the stated dimension bound by constructing a binary linear two-query decodable code whose length has polylogarithmic logarithm. The current derivation tracks two oriented chains with the same terminal.

## Status

NOT YET COHERENT for the final reduction. The chain identity and degree collision estimates below are unconditional. A bounded pair incidence estimate for the asymmetric chain transition is conditional.

## Invariant Object

A distribution on pairs of oriented walks, weighted by how many selected side coordinates agree. Its terminal collision is the degree count of a layered subset construction.

## Assumptions

Let `V` have cardinality `n`. Write `v_u` for the column of the original code at `u`. For every `u`, the collection `H_u` consists of `d` disjoint triples, each giving `v_u = v_a + v_b + v_t`. We use only this relation and the matching property.

## Notation

Each triple at `u` gives six oriented transitions `u -> t` with ordered side coordinates `(a,b)`. Write `z=6d`, `m=3d`, and `P(u,t)` for the transition probability after a uniform oriented choice. A fixed side coordinate `a` occurs in at most two choices at `u`. The same holds for any specified terminal `t`. Thus `P(u,t) ≤ 1/m`.

Fix a number of layers `r`, each indexed by the `ell`-subsets of `V`. A sequence of chosen transitions `u_{j-1} -> u_j` gives coordinates `(a_j,b_j)`. Let `p=ell/n`.

## Derivation Strategy

For a path from `i` to `t`, place `a_j` into the left layer and `b_j` into its partner on the right, sharing an `(ell-1)`-set avoiding both. The endpoint label of a tuple of subsets is the sum of the code columns in those subsets. Pair two paths from two systematic roots `i,i'` sharing `t`. After taking a product of the left and right layers for both paths, the resulting pair of endpoint labels differs by `v_i+v_i'`. This differs from a two-query code only in the needed density and selection of independent root differences.

## Main Derivation

1. The path label identity is exact. Summing the transition equations cancels every internal `v_{u_j}` twice and gives `sum_j(v_{a_j}+v_{b_j})=v_i+v_t`. Two copies with the same terminal cancel `v_t`, even when a vertex repeats earlier in one or both paths.
2. For a fixed left endpoint `(A_j)`, a path contributes at most one right endpoint since the layer is changed by swapping `a_j` with `b_j`. A path can contribute only if each `a_j` lies in `A_j`. Discarding the condition `b_j` lies outside its layer gives an upper bound. For two independently uniformly chosen paths, the expected number of corresponding pairs per endpoint, divided by `(pz)^{2r}`, is bounded by the expectation of `p^{-C} 1_{terminal collision}` where `C` counts layers with shared chosen side coordinate. Indeed two different elements of a uniformly sampled `ell`-subset are included with probability `ell(ell-1)/(n(n-1))≤p²`, while two equal elements are included with probability `p`.
3. The same weighted collision bound without the terminal condition is at most `(1+2/(pz))^r`. At each joint step and from any fixed pair of states, its shared-side probability is at most `2/z`. This yields good control on unrestricted path counts. The trivial terminal bound gains at most a factor `(2/z)+(2/pz)`, whereas a reference terminal expected to lead to useful density would require a factor comparable to `1/n`.
4. A sufficient condition for the terminal collision is bounded pair incidence. Define `M(a,t)` to be the number of `u` with a triple containing both `a` and `t`. If `max M ≤ D`, the shared-side kernel `S` on pairs of states, with entries normalized by `z²`, has column sums at most `2nD/z²`. For output `(s,t)`, the column sum is `sum_a M(a,s) M(a,t)/z²`. For fixed `t`, the matching property gives `sum_a M(a,t)≤2n`, proving the bound. Its row sums are at most `2/z`.
5. For the tilted pair transition, the exact weights correspond to `P tensor P + (p⁻¹−1)S`, and we can use `Q=P tensor P+p⁻¹S` as domination. Each independent transition sends probability mass to any one output pair with coefficient at most `1/m²` and to the diagonal with coefficient at most `1/m`. Once an independent transition occurs, each following shared-side transition sends an infinity norm bound to at most `2nD/(p z²)` times that bound. A run of `r` shared-side transitions has total mass bounded by `(2/(pz))^r`. If `p z ≥ 4r` and `2nD/(p z²)≤1/2`, expand by the last independent transition to obtain terminal collision at most `exp(1/2)[1/m+n/m²]+(2/(pz))^r`. The first lone diagonal estimate is `1/m`. The other suffix lengths sum to at most 1 times `n/m²`. Thus the weighted collision is `O(1/(delta² n))` with `ell = O((D+r)/delta²)` and `r ≳ log n`.

## Remarks and Interpretation

Using the code relations, two subsets with consistent systematic roots give the label identity for a two-query reduction irrespective of repeated code columns or coordinate repetitions. Pair incidence is not controlled by the matching assumption. Each fixed head permits at most one triple containing `a,t`, but different heads may all use the same pair. The bound on the shared-side kernel distinguishes this source of high terminal multiplicity from ordinary path branching.

## Boundaries and Non-Claims

Even under bounded pair incidence, the preceding expectation controls one degree average. Completing a density argument also takes a lower bound on common-tail paths between many pairs of roots, and an upper-tail or second-moment estimate to preserve edges by removing vertices of high degree. These are not consequences of the one expectation alone.

## Open Risks

- Under original assumptions `D` can be of order `n`. The additive interpretation is that many columns `v_u` have their translates by `v_a+v_t` among other columns. A reduction that can either exploit or handle this incidence is needed.
- Requiring roots to share a terminal may create disconnected families. Choosing independent root differences across suitable groups is a separate obligation.
- Degree control for a pair of fixed roots needs the four-path collision distribution, where equalities may occur between paths of the same root but side-layer choices for the two roots are independent.
