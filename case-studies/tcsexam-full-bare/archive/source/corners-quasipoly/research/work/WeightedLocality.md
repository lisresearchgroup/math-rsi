# Weighted common localization probe

Write T for uniform averaging on x+y=z in a finite abelian group, a=1_A, and let p=w_X(x)w_Y(y)w_Z(z) for nonnegative vertex factors. For r>1 define F=T(ap)/T(p^r)^(1/r) whenever T(p^r)>0. Write M and S for the probability laws on the additive surface with weights ap and p^r. Let δ=T(a) and q=r/(r−1).

At an attained factor maximum, differentiating log F in each positive log-factor shows M and S have identical one-coordinate marginals. Zero factors have zero marginals on both laws. For any event E specified by a product cut in the coordinate roles, replacing the factors by their restrictions gives F_E/F=M(E)/S(E)^(1/r). Thus a global factor maximum satisfies M(E)≤S(E)^(1/r) for each product cut. There is also an exact absolute-continuity calculation, independent of optimality:
`||dM/dS||_(L^q(S)) = δ^(1/q)/F`.
Indeed (r−1)q=r, so the power of p cancels on the support of M. If some relevant A points have p=0, replace δ by their supported density, which is at most δ. With F≥δ the norm is at most δ^(−1/r).

## Exact compatible coset choice

For a subgroup H of index K, a compatible cell C fixes x in common quotient class a, y in b, and z in a+b. T restricted to it is K⁻² times the corresponding average over H², and its corner-free property transfers after translation. The ratio for the localized group is
`F_local/F = K^(2(1−1/r)) M(C)/S(C)^(1/r)`.
If marginal equality holds and the y class b has M-mass = S-mass t, sum over a. Concavity gives Σ_a S(a,b)^(1/r) ≤ K^(1−1/r)t^(1/r). Therefore one compatible cell has F_local/F ≥ (Kt)^(1−1/r). A dense coset of the actual weighted marginal is thus a genuine common potential gain without making three independent choices.

The gain costs the exponent 1−1/r. Choosing it inverse polynomial in log(1/δ) could still permit polynomially many such arithmetic moves.

## Remaining comparison and budget

The factor weights w_X^r normalized on G are not the actual S marginals. For example S_X(x) is proportional to w_X^r(x) (w_Y^r * w_Z^r)(x), with the appropriate reflection. Control of actual marginals by their additive coset gains does not presently control that convolution conditional on arbitrary cuts or the relative graph moments. Replacing the denominator by the product of the three individual L^r norms forces equality with the normalized factors by stationarity, but the coset restriction ratio becomes K^(2−3/r) M(a,b)/(m_X(a)m_Y(b)m_Z(a+b))^(1/r). This version loses a quotient factor on correlated cosets, so it does not supply the same common gain.

For any fixed factors the derivative of log F with respect to t=1−1/r is −D(S||uniform on the additive surface). Optimizing F over factors constrains the integral of this entropy derivative across a parameter interval, since log F lies between log δ and 0. A polynomial t-range only has logarithmic multiplicative length in log(1/δ); this alone gives no small value of t·D needed for a fixed graph increment via rare cuts.

An optional comparison would construct a maximum-entropy law on the surface with given marginal laws m_X,m_Y,m_Z, then compare it to the reference obtained by deleting the additive relation, or to product weights m_Xm_Ym_Z conditioned on the additive relation. The stationary S is the entropy maximizer among laws on the additive surface with those marginals (the assertion follows directly by nonnegative relative entropy to S when supports match). But additive upper mixing of marginals does not give two-sided mixing for arbitrary cuts. For example m_Z uniform on G minus a tiny subgroup H has no substantial upper increment, while both x and y cut to H give a zero lower count. Uniform relative control of the entropy maximizer on the cuts carrying the negative graph moment is open. Mere total variation control would not suffice for exponentially rare cuts.

No bounded-weight maximizer, subgroup/Bohr localization iteration, or closure of the quantitative claim is asserted here.

## Attainment in closure and an entropy consequence

Rewrite F=T(a f^(1/r)), where f=p^r/T(p^r) is a probability density with respect to uniform on the additive surface. Take the closure of the normalized product-factor densities in the finite probability simplex. This closure is compact. F is continuous in f and attains its maximum there. Multiplying by a positive factor depending on one vertex and renormalizing is a continuous operation preserving the closure. Differentiating along these operations yields the same M/S marginal equality. Restricting to a product cut or a compatible coset cell of positive S mass also preserves the relevant closure, by normalizing the same cut on the approximating factors.

Put t=1−1/r and let U be uniform on the additive surface. For the maximizer M and S, E_M log f=E_S log f. The equality holds for approximating log-product densities with positive weights because the laws have equal marginals, and the logarithms converge in the support of S, which contains the support of M. Since dM/dS=a f^(−t)/F, nonnegative relative entropy gives
`0 ≤ D(M||S) = −log F − t D(S||U)`.
Also `D(M||U)=−log F+(1−t)D(S||U)`. Consequently F≥δ implies both entropies against U are bounded by log(1/δ)/t. Marginal entropy deficits obey the same bound.

This gives sparse-tail control at scale log(1/δ)/t. It is useful for removing large point masses before a weighted corner-codegree test. Its dependence on 1/t is circular if the log of the selected cut size is proportional to this entropy scale. The comparison to an arithmetic reference remains open.
