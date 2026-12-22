# A large-cut graph increment from almost absent triangles

This argument uses finite probability spaces, nonnegative integer moments and elementary inequalities. It supplies an increment in one projection on a large rectangle. The last section locates the arithmetic obligation needed to iterate it.

## Proposition

Let A be a corner-free set in an additive finite group of order n. Suppose its density α is positive and nα² ≥ 3. One of its three graph projections on (x,y), (x,z), (y,z), where z=x+y on A, has a product rectangle with density at least (1+σ)α whose two sides have density at least exp(−O(log(2/α)²)) among all vertices. One may use σ=1/10000.

More generally take three projections of a common tripartite collection of edge-disjoint triangles, with no other triangles, on finite vertex sets X,Y,Z. Put m=#triangles and a=m/(|X||Y|), b=m/(|X||Z|), c=m/(|Y||Z|). Under |Z|bc≥3 the same proof increases one projection relative to its density, with side loss exp(−O(log(2/a) log(2/min(b,c,a)))).

## Proof

Count all edge degrees on the corresponding uniform part, dividing by the size of the opposite part when a normalized degree is used. For each vertex, both projections incident to it count the same collection of labelled triangles; the relative degree normalized by its own graph density is the same in the two projections.

Let γ be the minimum of a,b,c and η=σγ. If in any part the normalized degrees above 1+σ times their graph density occupy an η fraction, this high-degree set times the opposite whole vertex part gives the claimed increment. Otherwise for a projection of density ρ≥γ, the sum of degrees on the high set divided by the part size is at most η≤σρ. Set τ=1/100. If a fraction ℓ has degree below (1−τ)ρ, then the mean ρ is at most
η + ℓ(1−τ)ρ + (1−ℓ)(1+σ)ρ.
Consequently ℓ≤2σ/(σ+τ)<1/50. Edges incident to the low-degree vertices of either X or Y account for less than m/50 each. Let X₀,Y₀ be the respective non-low-degree sets. The projection XY restricted to X₀×Y₀ has density greater than a/2 on these sets.

Let g and h be the Boolean adjacency functions on X×Z and Y×Z. For x∈X₀ and y∈Y₀ define u_x(z)=g(x,z)/E_z g(x,z) and v_y(z)=h(y,z)/E_z h(y,z). They each have expectation 1. Define
C_{uv}(x,y)=E_z (u_x(z)−1)(v_y(z)−1),
and define C_{uu} and C_{vv} by the same expressions with two independent vertices from the same good part. On the retained XY edges, exactly one vertex z is in both neighborhoods, so E_z u_x v_y is at most 1/(|Z|(1−τ)²bc)≤1/2. Hence C_{uv}≤−1/2 on these edges.

Take even k≥log₂(2/a), with k at most 2+log₂(2/a). Then
E_{x,y} C_{uv}(x,y)^k ≥ (a/2)2^(−k) ≥ 4^(−k).
Expanding the kth power and moving averages gives E_{x,y} C_{uv}^k = E_{z₁,...,z_k} P(z₁,...,z_k)Q(z₁,...,z_k), where P=E_x ∏_j(u_x(z_j)−1) and Q is the corresponding Y average. Cauchy–Schwarz bounds this by √[(E C_{uu}^k)(E C_{vv}^k)]. At least one self-moment is at least 4^(−k); say it is for u. Also every integer moment E C_{uu}^j≥0, since it is a mean of squares of a self-product average. Let q=8k. Since K(x,x')=E_z u_x u_{x'}=1+C_{uu}(x,x'), expansion gives
E K^q ≥ binom(q,k)4^(−k) ≥ 8^k4^(−k)=2^k.
The elementary binomial bound follows from multiplying (q−i)/(k−i)≥q/k for i=0,...,k−1.

Some x has E_{x'} K(x,x')^q≥2^k. For B=N_g(x), K(x,x') is the density of g(x',·) in B divided by the degree of x' in Z. That degree is ≥(1−τ)b, so
E_{x'} [E_{z∈B} g(x',z)]^q ≥ [(1−τ)2^(1/8)b]^q ≥ [(1.05)b]^q.
The final inequality follows by comparing eighth powers of the explicit positive constants. The Y case is identical with c. Since the variable E_{z∈B}g(x',z) lies in [0,1], its strict level set X' above (1+σ)b has relative measure at least b^q[(1.05)^q−(1+σ)^q]≥ (1/25)b^q. The inequality follows by difference of powers, since both bases are ≥1 and their difference is >1/25. The good X subset had size ≥49|X|/50. Also |B|/|Z|≥(1−τ)b. Thus X'×B has the claimed density and size.

## Exact relation to arithmetic support and its limitation

If the input A already lies in Γ(X,Y,Z)={(x,y): x∈X,y∈Y,x+y∈Z}, the proposition still applies to its projections. A density gain in XY gives
|A∩(X'×Y')|/|Γ(X',Y',Z)|
  ≥ (1+σ) |A|/|Γ(X,Y,Z)| ⋅
     [|Γ(X,Y,Z)|/(|X||Y|)]/[|Γ(X',Y',Z)|/(|X'||Y'|)].
The corresponding equations hold for XZ and YZ. If the arithmetic densities agree within a factor 1+σ/2 on the tested cut, this gives a true relative increment. Without such agreement, the oscillating arithmetic denominator can account for the entire increase. In addition, subrectangle size involves log(1/b) and log(1/c) of the projection densities. Arbitrarily iterating this bound permits logarithms of coordinate sparsities to multiply at each step. A complete route must control both effects across a common sequence, or replace this graph increment by one with better local dependence.
