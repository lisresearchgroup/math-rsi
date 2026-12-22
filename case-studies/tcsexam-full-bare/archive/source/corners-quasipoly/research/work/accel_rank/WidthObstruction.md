# Corner-free sets with large exact four-mode separation width

For every prime p and all sufficiently large d, put G=F_p^d and n=|G|. There is a corner-free set A with |A|≥n^(3/2)/20 such that every exact acceptor of the form

\[
\Phi(x',y',z',x,y)=\sum_{i=1}^C a_i(x')b_i(y')c_i(z')d_i(x,y)
\]

has C>⌊exp(d/50)/256⌋. This holds for the same A over every coefficient field of characteristic p. The factors are arbitrary functions, with no degree or support restrictions. Exactness means that for each (x,y)∈A and each h∈G, the value at (x′,y′,z′)=(x+h,y+h,x+y+h) is nonzero if h=0 and zero otherwise. There is no condition at any base outside A. In particular the bound applies when one uses different coordinate charts for the two arm predicates and allows cancellation between terms.

This shows that an exact separation-width bound subexponential in d does not hold for every corner-free set. The construction has density of order n^(-1/2), so it does not preclude such a bound for hypothetical corner-free sets above the quasipolynomial density threshold.

## Each fixed triple of vertex factor arrays certifies few bases

Fix a width C, a characteristic-p field K, and the functions a_i,b_i,c_i, with i=1,…,C. At base (x,y), put

\[
v_h=(a_i(x+h)b_i(y+h)c_i(x+y+h))_{i=1}^C \in K^C.
\]

The base is certifiable if v₀ is outside the linear span of the v_h with h≠0. Its indicator condition is precisely the existence of a functional on K^C vanishing on each v_h with h≠0 and nonzero on v₀. Let Y be the set of all certifiable bases. The needed functionals can be chosen simultaneously on Y because the d_i(x,y) are unrestricted as functions of the base. They produce one exact acceptor on all of Y.

Use the four-mode arithmetic tensor from [FullSupportRank.md](../resume_root/FullSupportRank.md), with W labels (−y,−x) for bases in Y. After multiplying by this acceptor, the only tensor entry at each W label is its designated representative. The weighted slice lower bound therefore gives a cost of at least |Y|. Each summand in the acceptor is a product of functions in the four separate modes, so multiplying the bare arithmetic tensor by this summand preserves its weighted slice upper bound. The rank synthesis over F_p extends to K by using the prime-field embedding. Summing the C decompositions gives

\[
|Y|\le 4C n^2 e^{-d/50}.
\]

No corner-freeness assumption on Y is required, since exact acceptance already guarantees uniqueness. In particular, if C=⌊exp(d/50)/256⌋, every Y has size at most n²/64. Hereafter d is large enough that C is positive. Acceptors of smaller width can be padded to width C.

## Counting the possible certifiable sets across all coefficient fields

There are m₀=3Cn entries of the three factor arrays. Treat the entries as independent indeterminates over F_p. For each (x,y), form a C-by-n matrix with columns v_h, whose entries are monomials of degree 3 in these indeterminates. Whether (x,y) belongs to Y is determined by the ranks of this matrix and the one with column 0 removed. These ranks depend only on the zero pattern of the square minors. Take the list of all minors of sizes 1,…,C of all n² full matrices. Minors of the smaller matrices are already in the list. Its size N and maximum polynomial degree D satisfy

\[
N \le n^2\sum_{r=1}^C\binom Cr\binom nr \le n^2 C(Cn)^C,
\qquad D\le 3C.
\]

For completeness, a list P₁,…,P_N of polynomials of degrees at most D in m₀ variables over F_p has at most

\[
(N+1)(m_0+ND+1)^{m_0}
\]

realizable zero patterns as evaluation points range over all extensions of F_p. For fixed k, let E⊆{1,…,N} be a realized set of k nonzero indices and take P_E=∏_{i∈E}P_i. At a point realizing another such set F, the polynomial P_E vanishes unless E=F, when it is nonzero. Thus these products for all size-k patterns are linearly independent over F_p. A putative linear relation can be evaluated at a witness for each pattern in its particular field. Their degrees are at most kD, so there are at most (m₀+kD+1)^{m₀} such patterns, by counting bounding exponent vectors. Sum over k. Every characteristic-p field has the requisite embedding of F_p.

It follows that the logarithm of the number of possible sets Y is O(C² n log n), uniformly across coefficient fields. With the chosen C, C≤n^(1/(50 log 2)), and therefore C² n log n=o(n^(3/2)), uniformly in p as d grows.

## Random selection and deletion

Choose S by keeping each of the n² bases independently with probability ρ=n^(-1/2)/10, and put M=ρ n²=n^(3/2)/10. The size of S has mean M and variance at most M, so the probability it is smaller than 3M/4 is at most 16/M.

For h≠0 the three points in an ordered corner are distinct. Thus the expected number of nontrivial ordered corners contained in S is n²(n−1)ρ³≤M/100, and by Markov the probability it exceeds M/4 is at most 1/25.

For each possible Y, set k=⌈M/4⌉. If |Y|≥k, independence and a union bound over k-subsets give

\[
\Pr(|S\cap Y|\ge k)\le\binom{|Y|}{k}\rho^k
\le (e|Y|\rho/k)^k\le (e/16)^k.
\]

If |Y|<k the probability is zero. The union over the exp(o(M)) possible Y has probability tending to zero. Hence there exists a realization with |S|≥3M/4, at most M/4 nontrivial ordered corners, and |S∩Y|<M/4 for every possible Y. Delete a point from each nontrivial corner originally contained in S. The remaining set A is corner-free and has |A|≥M/2. If a width-C acceptor existed, its vertex factor arrays would supply a set Y containing A, contradicting |S∩Y|<M/4.

This is an independent counting and deletion argument using the earlier weighted slice estimate only to bound the size of each possible certifiable set. It does not use an ordinary slice-rank lower bound for the ordered corner tensor.

## Uniform bound for subsets of the same example

The same choice can be made so that every nonempty A₀⊆A admitting an exact acceptor of width C≤⌊exp(d/50)/256⌋ has

\[
\frac{|A_0|}{|A|}<32e\, C e^{-d/50}.
\]

For each C, use q_C=4C exp(−d/50) and replace k in the preceding union bound by k_C=⌈4e q_C M⌉. Then the probability for a fixed certifiable Y of width C is at most 4^(−k_C). The bound O(C² n log n) on the logarithm of the number of Y is o(k_C), uniformly in C in this range. Indeed the ratio is O(C e^(d/50) (log n)/√n), which is O(e^(d/25)(log n)/√n) and tends to zero because n≥2^d. The sum of the failure probabilities over the widths tends to zero as well, since the minimum k_C is at least a constant times n^(3/2) exp(−d/50). The selected S then satisfies |S∩Y|<4e q_C M for every Y at every such width. Any A₀ is contained in a corresponding Y, and |A|≥M/2. In particular a width of at most exp(d/100) can certify only an O(exp(−d/100)) fraction of this corner-free set.

## Acceptors with false positives

Suppose Φ of width C is nonzero at h=0 on a set A₀ and has at most k nonzero outputs at nonzero shifts per base in A₀. It can be converted to an exact acceptor on A₀ of width at most C(k+1), possibly over an extension of the coefficient field. Choose such an extension containing at least n elements and an injection λ:G→K′. At each base choose the polynomial

\[
P_{x,y}(T)=\prod_{h\ne 0\, :\, \Phi(x+h,y+h,x+y+h,x,y)\ne0}(T-\lambda(x+h)).
\]

It has degree at most k. Multiplying Φ by P_{x,y}(λ(x′)) kills every false positive and preserves a nonzero diagonal, by injectivity of λ. Expanding P gives at most k+1 terms per original summand, placing λ(x′)^j in its X factor and the jth polynomial coefficient in its base factor. The width bound for the example holds simultaneously over all extensions, so all of A can admit such a Φ only if C(k+1)>⌊exp(d/50)/256⌋. The subset bound likewise holds with C(k+1) in place of C when that product is within its stated range. In particular Markov's inequality gives the same exponential scale for the product of C with one plus the mean number of false positives per base, by applying the subset bound to a half-sized subset with at most twice the mean number of false positives per base.
