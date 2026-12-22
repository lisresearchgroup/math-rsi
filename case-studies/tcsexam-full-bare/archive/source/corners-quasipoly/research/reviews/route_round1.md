# Round 1 route review

Fresh native Codex same-family reviewer: /root/route_review. Scope is the original statement, the tripartite reduction, the quantitative threshold bridge and failure modes of alternative routes. Inputs checked: /inbox/instruction.md, /inbox/deadline.txt, /app/Task/Basic.lean, /research/FORMAL_SPEC.md, /research/LITERATURE.md, and the pinned Mathlib local corners and real-power interfaces. No external or earlier research materials. Native same-family route review is provisional and covers the stated derivations only.

## Unconditional deductions

Let n=|G|, m=|A| and δ=m/n². The group identity implies n≥1. For n>1 take any nonzero d. For every x,y, corner-freeness gives
`1_A(x,y)+1_A(x+d,y)+1_A(x,y+d)≤2`.
Summing over G², the three translations are bijections, so 3m≤2n². Thus δ≤2/3 for every n>1. This uniform gap is sharp: in Z/3Z take A={(x,y):x−y∈{0,1}}, since for either nonzero d the three differences x−y,x−y+d,x−y−d exhaust the group. The δ>1/2 case must be handled. For n=1, the official factor equals 1.

Build a graph on three labelled copies X,Y,Z of G. Include (x,y) in XY iff (x,y)∈A, (x,z) in XZ iff (x,z−x)∈A, and (y,z) in YZ iff (z−y,y)∈A. For a triangle (x,y,z), put d=z−x−y. The three edge conditions are precisely membership of the three corner points, so d=0 for every triangle. Conversely every (x,y)∈A gives triangle (x,y,x+y). These triangles are edge-disjoint: each edge type determines the remaining vertex under z=x+y. The graph has 3n vertices, exactly m triangles, and at least m edges need removal. Its normalized triangle count is δ/(27n), and it is δ/9-far in the normalization by squared vertex count.

The threshold in the pinned `corners_theorem` is derived from tower-growth graph regularity. The graph reduction requires a new quantitative input. The reduction itself introduces only fixed numeric constants, 9 and 27.

For an additive subgroup H≤G, partition G² into products of H-cosets. Every restriction to a product coset translates to a corner-free subset of H². Averaging yields δ(G)≤δ(H) for extremal densities. In particular put e equal to the exponent and r=max_p dim_Fp G[p], for n>1. By invariant factors G is a product of r cyclic groups of sizes dividing e, with a cyclic subgroup of size e. Thus n≤e^r. Either this cyclic subgroup has log size at least √(log n), or some G[p] has log size r log p≥(log 2)√(log n). This reduces the full theorem to uniform exponent 1/300 estimates for all cyclic groups and all F_p-vector spaces, with the latter uniform in p. The cyclic estimate also follows from the same estimate for the integer interval [0,e−1]. Representatives of a cyclic corner-free set give an integer corner-free set because a nontrivial integer corner in this box has 0<|d|<e. This is a valid split of the unknown result, and qualitative estimates for those families still do not supply the needed rate.

For odd-order G, any S containing no nontrivial symmetric progression s−d,s,s+d induces a corner-free A={(x,y): x−y∈S}, of density |S|/n. The required rate includes the same quasipolynomial rate for 3AP-free sets. The converse shortcut via a single diagonal fiber fails: A={(x,y):x+y=z₀} is corner-free because any nonzero corner arm changes the coordinate sum, and its only nonempty diagonal fiber has all x∈G.

## Conditional bridge to the exact real-power bound

Suppose C>0 works uniformly in G, A and η with 0<η≤1/2 such that
`n≥exp(C (log(1/η))^600) and η≤δ` imply a nontrivial corner. It suffices that an integral threshold N(η) for the same assertion is at most this real threshold.

Define p=1/600, λ=log(3/2)/log 2∈(0,1), c=λC^(−p)>0. Empty A is immediate. For n=1 the result is the cardinality bound. Let n>1 and t=log n>0.

- If 0<δ≤1/2, take η=δ. Corner-freeness gives t<C(log(1/δ))^600. Raising nonnegative sides to p gives c t^p < λ log(1/δ) ≤ log(1/δ). Taking exponentials proves the normalized conclusion.
- If δ>1/2, take η=1/2. The same step gives c t^p < λ log 2=log(3/2), and the unconditional δ≤2/3 gives δ<exp(−c t^p).

This supplies exactly the original order of quantifiers for c and the actual real exponent. Multiplication by n² gives the original unnormalized inequality. If the quantitative input instead comes from a specialized removal bound `triangle count/(3n)^3 ≥ exp(−C log(1/δ)^600)` for δ≤1/2, substitute δ/(27n) to obtain the same size bound on the actual δ. To handle δ>1/2, use the assumed specialized threshold at density at least 1/2, or subsample a fixed fraction of A with an explicit cardinal rounding margin. Avoid silently applying a lemma requiring δ≤1/2 to dense inputs.

## Rank-route obstruction

For a_i=(x_i,y_i) put z_i=x_i+y_i. The corner tensor is
`T(a₁,a₂,a₃)=1[x₁=x₃]1[y₁=y₂]1[z₂=z₃]`.
On A³ it restricts to the diagonal. Independently reindex modes by (x₁,y₁), (y₂,z₂), (z₃,x₃). Those are three bijections on G², so the unrestricted tensor is precisely the n×n matrix multiplication tensor. It is independent of the underlying addition up to these separate relabellings. The additive structure survives in the relative identification of the three copies of the same set A.

The unrestricted ordinary slice rank is exactly n² over any field. For a direct proof over ℝ or ℂ, each mode flattening has distinct rows with disjoint support, each of squared norm n. Hence its mode Gram matrix is nI. If a slice decomposition uses spans U₁,U₂,U₃ of dimensions r₁,r₂,r₃ in the three factors, the orthogonal projection of T onto their product complement vanishes. The commuting-projection inequality bounds ||T||² by the sum of squared norms of its projections onto the three mode spans. Thus n³≤n(r₁+r₂+r₃). The trivial upper bound is n². The same proof with n replaced in the Gram norm by the squared weight sum applies to any nonzero mask depending only on d, including restricting the allowed increments to a fixed set containing 0.

For an all-field proof, extend scalars to an infinite field, which cannot raise slice rank. A slice decomposition yields subspaces U,V,W of the space of n×n matrices with codimensions a,b,c and with Tr(XYZ)=0 on U×V×W. Let r be the largest rank in U. The bound dim U≤nr can be proved directly. Change row and column coordinates so one maximum-rank matrix is diag(Iᵣ,0). For any other matrix in U with blocks P,Q,R,S, vanishing of the (r+1)-minors of diag(Iᵣ,0)+t[P Q; R S] gives S=0 from the degree-one terms and RQ=0 from the degree-two terms. The cases r=0,n are immediate. For 0<r<n, projection onto the Q,R blocks gives a totally isotropic subspace for the nondegenerate bilinear form obtained by polarizing tr(RQ). Its dimension is at most r(n−r), even in characteristic two. The block P contributes at most r², proving the bound. Choose X∈U of rank r. The map Y↦XY on all matrices has kernel dimension n(n−r), so dim(XV)≥nr−b≥n²−a−b. But XV lies in the trace-orthogonal complement of W, of dimension c. This proves a+b+c≥n².

The immediate polynomial construction over F_p^k uses three coordinatewise equality tests, each of degree (p−1)k. The standard minimum-degree slicing selects degree ≤(p−1)k in one block of 2k coordinates. This is exactly the median for monomial exponents in [0,p−1]^(2k), yielding no deviation saving. The exact rank argument above proves that a different expansion of the same tensor cannot achieve the required bound by ordinary slice rank.

## Ruling and next obligation

The graph conversion and the final real exponent conversion are sound. The generic qualitative graph theorem and unrestricted slice rank have concrete, different failures. A direct density increment on actual common coordinates is the live route. For elementary abelian groups, the quantitatively sufficient kind of step is a fixed relative density increase in a product of cosets of one subspace whose logarithmic index costs at most a fixed power of log(1/δ), whenever the group is larger than that cost. Iterating takes O(log(1/δ)) steps. More precisely, an index loss at most K(log(2/δ))^k per step and density multiplier at least 1+κ with fixed κ>0 give total logarithmic size loss at most K(log(2/δ))^k times 1+ceil(log(1/δ)/log(1+κ)), which is O((log(2/δ))^(k+1)). Any group larger than this total cannot terminate by exhausting the size condition; density then exceeds 1. Prime cyclic groups require a compatible interval or Bohr-set version, since they have no nontrivial proper subgroups. No such density-increment lemma is supplied by this review. An alternative positive route would need a specialized graph counting or removal input that uses the three edge sets' shared sum-coordinate structure.

## Memory update

Keep the exact 2/3 gap and threshold-to-rpow bridge. Use z=x+y graph arithmetic without normalization loss beyond 9 and 27. Reuse the exponent/rank split only if the two quantitative family estimates actually become available. Eliminate ordinary slice rank on the unrestricted corner tensor as a standalone route. The new mathematics is still a quasipolynomial count or density increment with one compatible ambient localization for all three edge sets; neither graph removal nor current slice-rank arguments provide it.
