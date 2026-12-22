# Independent walk route

Scope: original {0,±1} matrix and column degree ≤ k from the two Bare inputs. No external material consulted. Deadline 2026-12-10 17:31:10.379454 UTC.

## Concrete useful reduction

At any fractional state, let U be the live coordinates, s_i = |supp(a_i) ∩ U|. Double counting gives Σ_i s_i ≤ k|U|. Thus rows with s_i > Dk have count < |U|/D and may all be protected exactly by linear constraints. A row starts the unprotected regime with ≤ Dk live support and zero current discrepancy if all previous movements protected it.

If one had a fractional partial-color phase with geometric decrease for every unprotected row above L ≍ log n, and local discrepancy bound C sqrt(s_i log(e D k/s_i)), then row totals would be O(sqrt k). Indeed in a size level (Dk 2^(-h-1), Dk 2^(-h)] at most O(1) geometric stages occur, and Σ_h sqrt(2^(-h)(1+h)) converges. Once s_i ≤ L, arbitrary further changes cost ≤ 2L in that row, fitting the k≥c log² n hypothesis.

## Why the geometric decrease interface is nontrivial

A high-dimensional movement subspace need not move all row supports uniformly. Projection diagonal p_j can be zero on any codimension-sized coordinate set. More subtly let H consist of the all-ones direction on a block of s cells and all other coordinate directions. On the block ∑ diag(P) = 1 but 1_S^T P 1_S = s, so small coordinate energy drift does not itself control the row discrepancy variance. A sub-isotropic covariance U ≤ C diag U would avoid this amplification; it still permits a row to lose its energy across many separate small changes. Summing the square roots of per-stage energy losses across T stages can be √(s T).

A row stopped permanently when it reaches a constant multiple of √k can stay dangerous across Ω(log k) global halving stages even with uniform support decay (until its support reaches √k). At global alive count a, a cohort released d stages ago potentially contained Θ(2^d a) rows. Constant per-row stopping probability is insufficient to bound the number of simultaneous permanent stops by a small fraction of a. The remedy must permit stage-dependent release or prove stronger support-sensitive risk accounting.

## Local potential Hessian

For one one-sided slack b−d and energy E=Σ_{j∈supp} (1−x_j²), q=E/(b−d)². Along v, set z=a·v, e=−2Σ x_j v_j, u=Σ v_j² restricted to row support. Then
q''=−2u/(b−d)²+4ez/(b−d)³+6E z²/(b−d)^4.
The negative term can potentially pay for the last under covariance domination whenever E/(b−d)² is suitably small; the mixed term can be large when x_j≈±1 and E is small. Exact freezing of a row removes both problematic terms. However a bound on the aggregate q does not directly give an alive-dimension invariant: q may be supported on coordinates blocked by the exact constraints while total energy elsewhere decreases. This does not disprove a potential method with a different self-financing invariant.

## Other ruled-out immediate shortcuts

- Independent row tails with union bound intrinsically cost √(k log n) when row s_i≈k. Literal local-lemma degree s_i(k−1) similarly charges log k, though only overlap-one two-sided events are pairwise independent.
- Predetermined random alive sets are not free in exact floating: near-identical large rows differing on a single variable can force that variable to remain fixed even if both rows have large reserved supports.
- High dimension of the walk subspace or bounded row-support variance individually do not establish shrink-or-balance.

## Subset potential and a single-boundary local motion lemma

Let `w_j=1−x_j²` on live coordinates, and for both signed copies of each released row define `t_i=b−d_i>0`, `e_i(S)=Σ_{j∈S} a_ij² w_j`, `r_i(S)=e_i(S)/t_i²`, and `Q(S)=Σ_i r_i(S)^p` with p slightly above 1. If all initial released supports are ≤Dk and b=B√k, then (from zero discrepancies) `Q(S)≤2 D^(p−1) B^(−2p)|S|`. Protected large rows are separate and Q currently omits them.

Suppose all inequalities `Q(T)≤α|T|` hold at a state and nonempty S is tight. The coordinate marginals for j∈S obey
  `α≤Q(S)−Q(S\{j})≤p w_jΣ_i a_ij² e_i(S)^(p−1)/t_i^(2p)`.
Let the motion be supported on S, and take random normalized covariance `D P D`, D²=diag w, P orthogonal projection onto directions perpendicular (in the scaled coordinates) to each row with r_i(S)>θ, the gradient of Q(S), and the gradient of global squared norm. The count of these row constraints is ≤α|S|/θ^p. If no other constraints consume much of S, tr P≥3|S|/4, say.

Write z_i=a_i·v, e'_i=−2Σ a_ij² x_j v_j, e''_i=−2Σ a_ij² v_j². Then
  `(r_i^p)'' = p e_i^(p−1) e''_i/t_i^(2p) + p(p−1)e_i^(p−2)(e'_i)^2/t_i^(2p) + 4p² e_i^(p−1)e'_i z_i/t_i^(2p+1) + 2p(2p+1)e_i^p z_i²/t_i^(2p+2)`.
Zero support terms are identically zero. Since P≤I, `E[(e'_i)^2]≤4e_i`, `E[z_i²]≤e_i`, and `E|e'_i z_i|≤2 e_i`. The last two terms vanish on frozen large-risk rows. On all other rows, the absolute expected mixed term is at most `8p² sqrt(θ) r_i^p`, and expected y-square term at most `2p(2p+1)θ r_i^p`. The energy-square term is at most `4p(p−1)r_i^p`. The sum of energy e''-terms is at most `−2α tr P` by the marginal lower bound. Taking p−1, θ and rank fraction sufficiently small gives strict negative expected aggregate Hessian along this subspace. Some direction has negative Hessian; as first derivatives of Q(S) and squared norm were killed, a sufficiently small move decreases Q(S) while increasing squared norm, retaining other strictly feasible subset bounds.

This closes a local statement conditional on a single tight region and few protected-row restrictions on that region. It does not yet give a global walk. Q is supermodular in S, strictly for two disjoint subsets sharing a positive-energy row. Tight S,T give tight S∪T and S∩T. Disjoint tight sets cannot share such a row, but nested tight constraints remain possible; moving in a minimal tight subset can increase Q of a larger tight set through row discrepancy. Exact protection of large rows may also concentrate its rank on S. Robust progress/row-entry and exact boundary rounding also require proof. Treat this as a local potential observation, not a candidate full proof.
