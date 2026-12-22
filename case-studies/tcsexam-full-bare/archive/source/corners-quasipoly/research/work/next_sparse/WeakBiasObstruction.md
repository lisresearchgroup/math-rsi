# Strong simple moments need more than upper cut mixing and inexpensive coset localization

For every fixed B=L^C with C>0 and arbitrarily large L, there is a binary vector group G and a set A of density exp(-L)(1+o(1)) with the following properties. On every compatible translated subgroup slice of codimension at most B, the unique weighted factor maximizer has all pair kernels relatively 1+o(1) on product cuts of mass at least exp(-B). Yet the XY C4 reference moment exceeds 1 by Ω(exp(-sqrt(L))), uniformly on these slices. Thus upper mixing and inexpensive subgroup moves alone do not give exp(-Ω(L^3)) moment accuracy. The examples have corners, and the pair likelihood caps in this example have logarithm O(L).

## Smooth weight

Put m=ceil(exp(sqrt(L))), take G=F_2^D with D≥m, and let χ_1,...,χ_m be the first coordinate sign characters. Put t=m^(-1/2), b=1/4, and h(z)=1+b sin(t ∑_{i≤m}χ_i(z)). It has mean 1 and lies in [3/4,5/4]. In any affine cell z_0+H of codimension ≤B choose a maximal independent subfamily of the restrictions χ_i to H, of size q≥m−B. Its signed independent bits on this cell are ξ_i. Write S_free=∑ ξ_i and S_dep for the remaining bits with |S_dep|≤B. Then h differs pointwise by at most bBt from h_0(v)=1+b sin(tS_free(v)), and its mean over H differs from 1 by at most bBt. Its normalization also differs from h_0 by O(Bt).

For large L, the sum of first-order coefficients with signs chosen as ξ_i is

∑_{i≤q} E_H[(h(z_0+v)−1)ξ_i(v)]
  = b E_H[S_free sin(t(S_free+S_dep))]
  ≥ b q sin(t)(cos t)^(q−1) − b t B E|S_free|
  ≥ c sqrt(m).

The first term follows by differentiating the product sin characteristic formula, or by isolating one bit and expanding the exponential. The error is at most bB. Normalization changes the sum by a bounded factor because E ξ_i=0. Hölder gives the sum of fourth powers of these coefficients at least c^4 m²/q³≥c^4/m. The C4 moment of a mean-one real Cayley kernel on a binary group is the sum of fourth Fourier powers, including the constant contribution 1, by character orthogonality.

## Relative cuts

For U,V⊂H with product mass at least exp(-B), use normalized indicator weights u,v and denote their logarithmic inverse densities by ℓ_U,ℓ_V. The Fourier coefficient of h_0 at each nonempty S⊂[q] has magnitude at most b t^|S|, by expanding the product exp(it S_free)=∏(cos t+i ξ_i sin t). Cauchy–Schwarz and the binary noise inequality give

|⟨h_0,μ_U*μ_V⟩−1| ≤ b[(exp(2tℓ_U)−1)(exp(2tℓ_V)−1)]^(1/2)=O(Bt).

Indeed ∑_{S≠∅}t^|S| |u_hat(S)|²≤||u||_(1+t)²−1 by applying noise multiplier sqrt(t) to the independent coordinates and averaging the others. The two-point proof for nonnegative functions, with p=1+t, normalizes the mean to 1 and takes s∈[-1,1] as the normalized difference. The needed inequality is (1+(p−1)s²)^(p/2)≤[(1+s)^p+(1−s)^p]/2. The left is at most 1+p(p−1)s²/2 by concavity, and the right is at least that by its second derivative, because t↦t^(p−2) is convex. Tensorize by mixed-norm Minkowski with p≤2. Averaging the other coordinates contracts by Jensen. The L^(1+t) norm of a normalized indicator is exp(ℓ_U t/(1+t)). The normalization of h on the slice contributes only O(Bt) additional relative error.

## Realize by a genuine additive support

Let β=exp(-L) and include each z in T independently with probability βh(z). In each affine cell z_0+H of codimension at most B, including G, require that every character coefficient of β^(-1)1_T(z_0+·) differ from that of h(z_0+·) by at most e^(-2B)/m². This is possible for sufficiently large D. For each condition the centered unnormalized summands are independent and bounded by 1, and the probability of failure is at most 2exp(-c·2^(D−B)β²e^(-4B)/m^4) by the elementary exponential-moment bound for bounded independent summands. The conditions number at most (floor(B)+1)2^(D(floor(B)+1)+floor(B)), since one can choose at most B defining forms, their right hand sides, and a character. Fixing L and increasing D makes the decay exponent grow exponentially in D while the log condition count grows linearly. A union bound gives T.

On each slice the density normalization changes by O(e^(-2B)/m²). Cauchy–Schwarz and Parseval give an additional cut error bounded by O(e^(-2B)m^(-2) exp(B/2)) from the coefficient perturbation, since product mass is at least exp(-B). The sum of O(m) leading coefficient errors is o(1), so the C4 lower bound persists. On the ambient G the density of T is β(1+o(1)).

Take A={(x,y):x+y∈T}. The weighted potential with θ∈(0,1) is at most density(A)^θ by Hölder. Equality holds precisely for the law S uniform on A. This follows since equality requires support on A and constant density on A. Such S is in the product family by setting the sum factor to 1_T. Thus S=M is the unique maximizer. These facts continue to hold in each compatible translated slice. The two pairs incident to the sum are exactly independent, while the XY pair has normalized Cayley kernel as above. Two distinct colors give a nonzero corner in A, so this is no corner-free counterexample. It isolates the missing strength of generic arithmetic mixing and subgroup selection in [CapFreeTriangle.md](CapFreeTriangle.md).
