# A graph-only triangle deficit implies a large rectangular increment

Let f:X×Y→{0,1}, g:X×Z→{0,1}, and h:Y×Z→{0,1} on finite uniform spaces, with densities α_f, α_g, α_h. Assume each degree of g or h on its first coordinate is between (1−η) and (1+η) times its density. Fix an absolute triangle deficit c₀>0:
E f(x,y)g(x,z)h(y,z) ≤ (1−c₀)α_f α_g α_h.
Then for η small depending on c₀, either g or h has density gain 1+c₁ on a rectangle with each side's relative measure exp(−O(log(1/α_f)·log(1/min(α_g,α_h)))). One can include the degree escape as another rectangular increment or trim it with controlled mass, depending on the caller.

Proof. Normalize g,h by their densities and subtract their row means, giving g', h'. The deficit and lower row degrees imply
E_{x,y} (f/α_f)(x,y) E_z g'(x,z)h'(y,z) ≤ −c₀/2.
For even p≈max(2,log(1/α_f)), Hölder yields ||E_z g'h'||_{L^p(X×Y)}≥c₀/(2e). Expanding the even power and applying Cauchy–Schwarz on the p samples of z shows this norm is at most
(||E_z g'(x,z)g'(x',z)||_p · ||E_z h'(y,z)h'(y',z)||_p)^(1/2).
Thus at least one centered Gram kernel C has norm ≥c₀/(2e). Every integer moment of C is nonnegative: write E C(x,x')^j = E_{z_1,...,z_j}(E_x ∏_i g'(x,z_i))².

Let B=E_z (g/α_g)(x,z)(g/α_g)(x',z) for this kernel (or use h). Then C=B−d(x)d(x'), where d(x) is normalized row degree. Put a=(1+η)^2. Pointwise 0≤a+C≤B+4η. For sufficiently large integer multiple P=O_{c₀}(p), binomial expansion gives
E(a+C)^P ≥ binom(P,p)·(c₀/(2e))^p ≥4^p,
since each moment is nonnegative and a≥1. Thus ||B||_P≥1+c₂ for η sufficiently small.

Now B^P is a mixture of products of row restrictions. For a common list z=(z₁,...,z_P), let X_z={x:g(x,z_i)=1 for all i}. Then
B(x,x')^P = α_g^(−2P) E_z 1_{X_z}(x)1_{X_z}(x').
Since ||B||_P≥1+c₂, the distribution with density proportional to B^P puts almost all its weight on S={B>1+c₂/2} as p grows. Discard the tiny terms with μ(X_z)<c α_g^P, whose total weight relative to E B^P is at most c². There exists a surviving X' with E_{x,x'∈X'} B(x,x')≥1+c₃. Take p larger by a c₀-dependent factor so the previous errors are smaller than c₂/10.

Writing the last average as E_z d_{X'}(z)^2/α_g², where d_{X'}(z) is the degree proportion into X', there must be a subset Z' of measure ≳c₃α_g² with d_{X'}(z)≥(1+c₃/4)α_g: otherwise the second moment is bounded by (1+c₃/4)^2α_g² plus that exceptional measure, contrary to the lower bound (for 0<c₃≤1). This gives the claim.

This argument applies to arbitrary graph pair projections. To use an increment in corners, one must transport it from the selected graph pair to the same arithmetic-support A while keeping all three ambient coordinate sets usable. Restricting a dense pair X'×Z' without regulating x+y=z can slash the other pair densities by factors that swamp this constant gain. The result therefore identifies a precise input for a coupling argument rather than closing the main target.

## A common potential and its precise large-value obstruction

If A is inside arithmetic support on X×Y×Z in G³, with coordinate densities a_X,a_Y,a_Z, define α=|A|/(|G|² a_Xa_Ya_Z). This rescales the ordinary graph pair density by the opposite coordinate density. Any rectangular graph density increment increases α by exactly the same factor while leaving the third coordinate set intact. Thus simultaneous graph increments do have a monotone common potential. The obstruction is its upper bound: α can exceed 1 whenever E_{x,y}1_X(x)1_Y(y)1_Z(x+y) is much greater than a_Xa_Ya_Z. A successful repair must treat a large-value α as an arithmetic structural event and preserve the necessary normalized A density or reset with an absolute A density gain in a smaller common group.

For a subgroup H, let Q=G/H and record (U,V,W)=(x+H,y+H,x+y+H) under the uniform distribution on A. Write P_i for the corresponding quotient distribution under the individual uniform coordinate set. If α' denotes the same relative density in the selected aligned H-cosets, then the following is exact:
E_A log α' − log α = 2 log |Q| − H(U,V) − Σ_i [log |Q| + E_A log P_i(U_i)].
The first two terms are the joint entropy deficiency; each bracket is no more than the marginal entropy deficiency (the difference is a relative entropy), and each marginal deficiency is no more than the joint one. Therefore the potential α·(a_Xa_Ya_Z)^θ is average-nondecreasing under arbitrary coset refinements for θ≥2/3, but a graph rectangle may shrink the product a_Xa_Ya_Z by exp(−polylog) while gaining α by only a constant. This does not give a single θ that serves both operations.
