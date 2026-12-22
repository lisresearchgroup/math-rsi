# A weighted localization potential with exact marginals

Fix a finite additive ambient domain Ω (coordinate pairs in G or an oriented coordinate rectangle). Every point is encoded as the additive triple (x,y,z=x+y). For r>1 put θ=1−1/r. For nonnegative coordinate weights w_i define
\[
F(w)=\frac{\mathbb E_\Omega 1_A\prod_i w_i}{(\mathbb E_\Omega\prod_iw_i^r)^{1/r}}.
\]
Write S=Q_S for the reference probability on Ω with weight ∏w_i^r, and M=Q_M for the probability with weight 1_A∏w_i. On the positive locus,
\[
M(x,y)=\frac{1_A(x,y)S(x,y)^{1/r}}{|\Omega|^\theta F}.
\]

## Optimum and exact marginal equality

The normalized factorized family might not be closed, so take its closure in the finite probability simplex on Ω. The expression \(F=|\Omega|^{-\theta}\sum_A S(x,y)^{1/r}\) is continuous, and has a maximizer in this closure. Multiplication of S by a positive coordinate tilt s^r, followed by normalization, preserves the closure; this follows by applying the same operation to converging normalized factorized weights. Conditioning on any rectangle or individual coordinate subset of positive S mass also preserves the corresponding closure, by replacing zero tilts by limits of positive tilts. The same argument works after passing to compatible child ambient rectangles.

At a positive maximizer F, tilt the i-th coordinate weight by exp(t h_i). Differentiating log F at t=0 gives \(E_Mh_i-E_Sh_i=0\), since both signs of sufficiently small t are feasible. Hence all three coordinate marginals of M,S are exactly equal, say μ_i. The second-derivative condition yields
\[
\operatorname{Var}_M(\textstyle\sum_i h_i)\le r\,\operatorname{Var}_S(\textstyle\sum_i h_i).
\]
More generally for multiplicative nonnegative coordinate tests f_i, optimality yields
\[
\mathbb E_M\prod_i f_i \le (\mathbb E_S\prod_i f_i^r)^{1/r}.
\]
In particular any rectangle restriction E inside Ω has \(F_E/F=M(E)/S(E)^{1/r}\le1\). The likelihood \(dM/dS\) has exact L^{1/θ}(S) norm \(\delta_S^{\theta}/F\), where δ_S=|A∩supp(S)|/|Ω|≤δ=|A∩Ω|/|Ω|; this follows by raising the displayed pointwise formula to power 1/θ and summing. Jensen gives \(F≤\delta^\theta\), and initial weights 1 give \(F≥δ\).

For Ω=G², any coordinate marginal μ_i has pointwise density ≤F^(−1/θ) relative to uniform G. For U⊂G, Hölder on the corresponding coordinate restriction gives \(M(U)\le F^{-1}(|U|/|G|)^\theta S(U)^{1/r}\); use equality M(U)=S(U) and divide when nonzero. This is polynomial in log1/δ in the logarithm when θ is inverse polynomial in log1/δ, but its dependence on 1/θ matters for the size of later rectangle cuts.

In entropy language log F = θ H(M) − D(M||S)/r − θ log|Ω|. At exact factorized S, matching marginals imply D(M||S)=H(S)−H(M). The identity persists for limits by restricted-support continuity of the relevant finite weighted sums if the limiting laws are approached with matching marginals; the derivative formulation above requires no entropy-limit claim.

## Subgroup localization

For Ω=G² and H≤G of index K, suppose a coset b of a selected coordinate has marginal t under both laws. Decompose the other two coordinates into K compatible coset pairs labeled a, and restrict S,M to each cell. Their normalized child F obeys
\[
F_{a,b}/F=K^{2\theta}M(a,b)/S(a,b)^{1/r}.
\]
Since Σ_a M(a,b)=Σ_a S(a,b)=t and Jensen gives Σ_a S(a,b)^(1/r)≤K^θ t^(1/r), some child has \(F_{a,b}/F\ge(Kt)^\theta\). Thus a structural increment of the actual S marginal in a coset raises F. It does not require selecting a slice by a separate min-degree pruning threshold.

## Bohr localization by overlapping covers

Let Ω=U×V in a pair of additive coordinates. Fix the second label in a slice v+B having common marginal mass t. Cover the first coordinate by all windows a+C with a∈U−C. Each x∈U belongs to exactly |C| windows. For the child base (a+C)×(v+B), average the reference and A cell masses over centers; both averages are |C|t/|U−C|. The same Jensen argument, with normalization from |U||V| to |C||B|, gives some child with
\[
F_{\rm child}/F\ge\left(\frac{|U|}{|U-C|}\frac{|V|}{|B|}t\right)^\theta.
\]
Weights outside the old base domain can be set to zero, so a child base is allowed to extend past the old domain. This uses only the expected cell count, not a Bohr-coset partition. If U is a regular Bohr set, C is a sufficiently tiny sub-Bohr set, and t>(1+ε)|B|/|V|, this raises F. C can be chosen much smaller than B to retain asymmetric ambient scales. If localizing the derived coordinate z, use the small old base as the covering coordinate and compare z-marginal density to the large old base: when U is large and V a tiny dilate, U+V has size (1+small)|U|. This gives the correct measure comparison. The uniform cross-sifting proof in one-dimensional-increment.md needs a local regular-Bohr adaptation before it supplies such B inside an arbitrary existing Ω.

## Genuine unsolved gates

1. S is a factorized law on additive triples, or a limit of such. Its actual marginals μ_i are not its normalized factor weights. No known derivation here turns robust additive upper regularity of the μ_i into \(S(U_i\times U_j)\le(1+o(1))\mu_i(U_i)\mu_j(U_j)\) on all needed scales. Candidate entropy comparison with the product of marginals restricted to x+y=z runs into possible large log factor ratios or boundary faces. Sinkhorn repair using a small pair-conditional L² operator needs a positivity/L∞ control for correction.
2. If the reference rectangle bound were known, optimality only gives \(M(E)\le S(E)^{1-\theta}\); controlling the factor \(S(E)^{-\theta}\) requires log inverse cut mass ≪1/θ. The guaranteed marginal cap involves log F⁻¹/θ, so plugging it naively into absolute graph grid cutoff sizes fails. To avoid this, a counting proof should use the relative likelihood norm (whose logarithm is at most log1/F independent of 1/θ) and the full multiplicative test inequality, rather than apply the absolute graph norm black box.
3. Even if S resembles an additive product of its marginals, its projections can be pointwise sparse with large normalized values; higher coupled moments of M against product μ_i are not directly controlled by the relative L^q likelihood bound. A sparse/densified triangle estimate or likelihood-based lower-tail argument is still needed.
