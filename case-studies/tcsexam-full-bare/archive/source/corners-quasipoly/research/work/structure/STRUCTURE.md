# Structural route, batch 1

## Coset reduction to two families

For any subgroup H ≤ G, partition G × G into pairs of cosets (a+H)×(b+H). Translate each slice by (−a,−b). Its density is computed with denominator |H|², and its corner-freeness follows since any corner with nonzero increment in H translates to the same corner in G. The global density is the average slice density. It is therefore bounded by the extremal density for H.

Write the invariant-factor decomposition of nontrivial G as the product of cyclic groups of orders 2 ≤ m₁ | ⋯ | mᵣ. Let L=log|G|. If log mᵣ ≥ √L, we may restrict to the largest cyclic subgroup. Otherwise L ≤ r log mᵣ gives r > √L. Any prime p dividing m₁ divides every mᵢ, and G contains (Z/p)^r. The logarithm of its order is at least log(2)√L. Thus uniform exp(−c₀(Log |H|)^(1/300)) bounds for all cyclic H and all elementary abelian H would imply the official bound with c=c₀(log 2)^(1/300). The cyclic case follows from the same bound for integer grids [m]² by pulling back along representatives 0,...,m−1: any integer-grid corner has nonzero increment of magnitude <m and maps to a modular corner.

No proof of the required bounds for either family has been obtained. Elementary abelian uniformity over p is essential, unless a separate p-dependent split supplies it. The invariant factor decomposition is available mathematically; Lean API still to locate.

## Induced-matching characterization

For a finite A ⊆ G×G and s ∈ G let Xₛ={x:(x,s−x)∈A}. The s-colored edges of the bipartite graph A are the matching x ↔ s−x on Xₛ and s−Xₛ. The corner-free condition is equivalent to each of these matchings being induced. Indeed, an extra A edge (x,s−u), x,u∈Xₛ with x≠u, yields the corner based there with increment u−x and other points (u,s−u),(x,s−x). Conversely the arm endpoints have the same color s and the base is a cross edge.

## Naive slice-rank barrier in (Z/p)^r

The tensor on A×A×A of aligned corners equals the diagonal tensor. It is the restriction of the polynomial
δ(y₀−y₁) δ(x₀−x₂) δ((x₁+y₁)−(x₂+y₂)),
where each δ is the product of r polynomials 1−zᵢ^(p−1). The total degree is 3r(p−1). Reduction of variable powers to ≤p−1 preserves values and does not increase degree. Each monomial has one of three parts of degree ≤r(p−1) in that part's 2r variables. That cutoff is precisely the midpoint of the degree distribution on monomials with each exponent in [0,p−1]. Thus this direct counting bound gives at least 3p^(2r)/2 slices, too large even for a density <1. This pins the obstruction to the standard pigeonhole estimate, not to all possible rank refinements.

## Exact obstruction to direct product amplification

The product of two corner-free sets is corner-free, but this is a lower bound on the extremal density of a product. Its reverse fails already over F₂². In F₂, a nonzero corner consists of any three distinct array cells, so the maximum is 2 of 4. In F₂² let A consist of all ordered linearly independent pairs. There are 3·2=6 pairs, exceeding 2·2=4. If (x,y) is independent then the only nonzero candidates d are x,y,x+y. For d=x the first shifted coordinate is zero, for d=y the second shift gives zero, and for d=x+y the first shifted coordinate becomes y. In every case one of the shifted pairs is dependent. Thus A is corner-free. No direct multiplication of upper bounds across a decomposition is valid.

## Exponent-two constant bound

If every d=-d (e.g. over F₂), at each (x,y)∈A set
H={d:(x+d,y)∈A}, V={d:(x,y+d)∈A}, D={d:(x+d,y−d)∈A}.
All contain 0. H∩V has no nonzero element by the base corner. H∩D has no nonzero d by the corner at (x+d,y) with increment −d. V∩D has no nonzero d using d=−d and the corner at (x,y+d) with increment −d. Hence |H|+|V|+|D|≤ n+2 pointwise. Summation over A gives the sum of squares of row, column, and sum-color sizes, at least 3|A|²/n by Cauchy–Schwarz on the n fibers of each family. So |A|≤ n(n+2)/3. In a general group the correct third constraint is V∩(−D)={0}. Applying the three constraints to d and −d bounds the total at these six signed directions by 3 via a 6-cycle. This recovers only a constant bound and confirms that these local pairwise exclusions need a higher-order input to give decay.

## Why additive pair projections complicate a spreadness iteration

Upper-regularity extraction on the ordinary bipartite graph can be obtained using a rectangle density potential. A corners count involves the three pair projections xy, yz, xz on the single arithmetic support S={(x,y,z):x+y=z}. Rectangles selected for those three graphs restrict S to arbitrary coordinate sets X,Y,Z; the resulting projection xy is supported on 1_Z(x+y) and need not have nearly constant marginal counts even when X,Y,Z are each dense. Iterating arbitrary rectangles cannot justify counting in such a support. A viable spreadness route must give a common ambient increment or a structured replacement with explicitly controlled arithmetic incidence, along with quasipolynomial parameter loss.
