# A same-input arithmetic mask mixing gate

Let A⊂G² lie inside the arithmetic support on X,Y,Z, and let X_s={x:(x,s−x)∈A}. In the tripartite triangle test, keep the yz and xz edges from A and replace only xy by the arithmetic support mask. The resulting count, normalized by |G|³, is exactly
  M_Z = |G|⁻³ Σ_{s∈Z} Σ_{x,u∈X_s} 1_Z(s+x−u).
Indeed the two A edges represent (x,s−x) and (u,s−u), and the xy edge being tested is (x,s−u), whose sum is s+x−u.

Let n=|G|, m=|A|, and suppose Z has the following one-sided additive rectangle mixing at thresholds (ε,τ): for any s and any U,V of densities at least τ, E_{u∈U,v∈V}1_Z(s+u−v)≥(1−ε)|Z|/n. Then for τ≤m/(2n|Z|), colors |X_s|≥τn carry at least m/2 total A edges. The displayed identity and Cauchy–Schwarz give
  M_Z ≥ (1−ε)(|Z|/n)n⁻³ (m/2)^2/|Z| = (1−ε)(m/n²)^2/4.
No averaging over independently chosen A's or unsupported same-input replacement occurs. This is a clean sufficient additive gate for mask completion, and analogues for the other projections follow by relabeling x,y,z. It only bounds the hybrid count, so a graph argument still has to compare the actual xy graph to this supported mask.

## Why elementary high-moment smoothing does not yet produce the gate

Writing the rectangle test as <μ_Z(s+·),h_{U,V}>, where h_{U,V}=μ_U∘μ_V, a large positive or negative discrepancy gives ||h_{U,V}−1||_p≳ε for p≥log(1/μ(Z)). If the positive side is large, the exact difference-convolution moment step in HIGH_MOMENT.md selects dense intersections C⊂U,D⊂V with differences concentrated in a level set of h_{U,V}. Smoothing its bounded indicator yields a coset density increment for U or V. It does not ensure overlap with Z or a density increment for Z. For the genuine hybrid test U=V=X_s this is an increment only in one A color fiber. Its density typically has the factors of both ambient coordinate sets and relative A density, so a constant gain there need not increase X or Y. Chosen almost-period subgroups can depend on the single color s. Pigeonholing their choices across colors has no controlled polylog loss.

Trying instead to smooth the bounded indicator 1_Z directly asks for absolute tolerance ε·μ(Z), not ε, because the hybrid wants multiplicative mixing on Z. Ordinary sampling then has complexity polynomial in 1/μ(Z). Grid Hölder with one exponent 2 controls an additive autocorrelation of Z but incurs the inverse square root of the other test set's density, giving the same scale obstacle. Both high exponents avoid that loss but introduce full additive biclique moments, for which the necessary inverse/locality estimate has not been proved here.

Smallest missing additive interface in this batch: turn a witnessed bound E_{u,v∈X_s}1_Z(s+u−v)<(1−ε)μ(Z), robustly over enough heavy colors of the *same A*, into either (a) a polylog-cost common ambient locality with actual A-density gain, or (b) a Z density gain with proof that the corresponding common coset choice retains enough A. An increment for the witnessing fibers alone does not supply either conclusion. The full arithmetic-support obstruction AMBIENT_OBSTRUCTION.md shows that arbitrary ambient masks cannot bypass this gate with a polynomial triangle-count baseline.
