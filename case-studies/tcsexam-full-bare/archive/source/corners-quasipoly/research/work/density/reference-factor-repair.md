# Repairing the actual marginal to factor-weight bridge

This is a finite-group proof for the weighted optimization route. It converts robust additive spread of the actual marginals of a factorized reference law into approximate product factors, after removing vertex sets of small marginal mass. It also handles limiting factorized laws. It does not settle the exponent/cut-size or weighted sparse triangle gates.

## Setup

Let R be a probability law on additive triples (x,y,z=x+y) in G, in the closure of normalized factorized weights, with marginal densities μ_i relative to ambient uniform measures. Assume:
1. \(0\le\mu_i\le M\).
2. For each i, \( |\mu_j*\mu_k-1|\le\varepsilon\) on all but μ_i-mass τ, with appropriate reflections for the equation. Take τ≪ε/M.
3. For distinct i,j,k, any normalized weighted cuts of μ_i,μ_j with respective masses at least η_0 give additive correlation with μ_k at most 1+ε. The cuts may instead be taken from weights dominated by \(\mu_i/(1-O(\tau))\), with masses at least η_0; this follows from cross-sifting against μ_k allowing general bounded nonnegative weights. All involved cut normalized weights have ambient L∞ at most O(M/η_0).

The second hypothesis follows from small centered self-correlations in high even Lp by the Fourier tuple Cauchy–Schwarz inequality, followed by Markov; tail ~ε^p can be made below τ/M by p polynomial in log M and log1/τ. Both upper self-correlation/cross-cut tests can be sourced from absence of a suitable density increment in μ_i via the weighted cross-sifting argument.

Remove the three exceptional sets from R and condition on the remaining domain, obtaining R_0 of mass retention at least 1−3τ. Let ν_i be its marginals. Then ν_i≤μ_i/(1−3τ), and \(\|\nu_i-\mu_i\|_1\le O(\tau)\). Since the two other marginals are bounded, the convolution at every point changes by at most O(Mτ). For every vertex in supp(ν_i), its convolution of the two other ν marginals is therefore 1+O(ε).

Let P be the product of the ν_i restricted and normalized on additive triples, and λ_i its marginals. Thus \(\lambda_i/\nu_i=1+O(\varepsilon)\) pointwise on supp(ν_i). For each pair, write \(P^{ij}(x,y)=\nu_i(x)\nu_j(y)s_{ij}(x,y)\) relative to the uniform product measure. Then \(0\le s_{ij}\le M'=O(M)\), with \(s_{ij}\) equal to the third ν-weight at the determined coordinate divided by the normalizer. Hypothesis 3 gives
\[
P^{ij}(U,V)\le(1+O(\varepsilon))\nu_i(U)\nu_j(V)+\kappa
\]
for arbitrary subsets U,V, with κ=O(Mη_0) handling the small cuts by the pointwise cap. Choose η_0 so κ≪1/M.

## A coercivity lemma

Let arbitrary real φ_i be centered under ν_i, and \(A_1=\sum_i\|\phi_i\|_{L^1(\nu_i)}\). For small enough absolute ε and κM, we claim
\[
\mathbb E_P|\phi_1+\phi_2+\phi_3|\ge c A_1
\]
for an absolute c>0.

Normalize A_1=1 and take \(R_\ast=10^4 M'\). If total L¹ mass on tails |\phi_i|>R_\ast is at least 1/100, some axis i has such mass at least 1/300. Its tail event U satisfies ν_i(U)≤1/R_\ast. On U the contribution in absolute value of \(\phi_i\) is at least (1−Oε)/300. Other axes' contributions on U are bounded by \(M'\nu_i(U)\sum_{j\ne i}\|\phi_j\|_1\le 1/10^4\) by the pair kernel cap. This yields the claim.

Otherwise clip away the tails and recenter each function under ν_i, obtaining \(\psi_i\) bounded by \(2R_\ast\) with \(\sum_i\|\phi_i-\psi_i\|_1<2/100\). For h≥0 on axis j, bounded by B, integrate the upper-cut estimate over h's superlevel sets: for any U on axis i,
\[
\int_{X_i\in U} h(X_j)dP\le (1+O(\varepsilon))\nu_i(U)\mathbb E_{\nu_j}h+B\kappa.
\]
Consequently the positive part of the density of this weighted projection minus its ν_i baseline \(\mathbb E_{\nu_j}h\) has L¹ norm at most \(O(\varepsilon)\mathbb E_{\nu_j}h+B\kappa\). Its total signed mean is bounded by \(O(\varepsilon)\mathbb E_{\nu_j}h\) by the pointwise marginal λ_j comparison, so its whole L¹ norm obeys the same bound up to constants. Splitting a bounded centered signed h into positive and negative parts gives
\[
\left\|\mathbb E_P[h(X_j)\mid X_i]\right\|_{L^1(\lambda_i)}
\le O(\varepsilon)\|h\|_{L^1(\nu_j)}+O(B\kappa).
\]
Take i with largest \(\|\psi_i\|_1\ge (1-2/100)/3\). Conditional Jensen bounds the expectation of \(|\sum\psi_i|\) below by the conditional expectation's L¹ norm. Its \(\psi_i\) term contributes at least (1−Oε)\|\psi_i\|_1, and the other two terms cost at most \(O(\varepsilon+R_\ast\kappa)\) by the last display. Restoring the tails costs \(O(1/100)\) under λ_i. This proves coercivity.

## Compare R_0 and P

For strictly positive factor weights on the remaining supports, write
\[
\frac{dR_0}{dP}=\frac{\exp(g)}{Z},\quad g=\sum_i\phi_i(X_i),
\quad\mathbb E_{\nu_i}\phi_i=0,\quad Z=\mathbb E_P\exp(g).
\]
Since \(R_0\) has marginals ν_i, \(D(R_0\|P)=-\log Z\ge0\), so Z≤1. The pointwise marginal comparison gives \(|\mathbb E_P g|\le O(\varepsilon) A_1\), and coercivity gives \(\mathbb E_P g_+\ge c' A_1\). The elementary inequality \(e^u\ge 1+u+(u_+)^2/2\) and Jensen now imply
\[
1\ge Z\ge 1-O(\varepsilon)A_1+\tfrac12(c'A_1)^2.
\]
Thus \(A_1=O(\varepsilon)\), \(\log Z=O(\varepsilon^2)\). Outside sets of ν_i-mass O(\(\sqrt{\varepsilon}\)), each log factor is O(\(\sqrt{\varepsilon}\)) by Markov; on triples avoiding all these sets the pointwise ratio \(dR_0/dP=1+O(\sqrt{\varepsilon})\). Hence there is a pointwise reference comparison after a small vertex-only removal.

If R_0 is only in the closure of factorized weights, choose a sequence of strictly positive normalized factorized measures converging to it on its positive marginal supports. Such a sequence can be obtained by first restricting approximants to those supports, then perturbing each factor to positive values, with perturbation chosen individually small. Their marginals \(\nu_i^{(n)}\to\nu_i\) uniformly relative pointwise on the fixed finite supports because every ν_i atom there is positive. Use the same P, center their log factors under \(\nu_i^{(n)}\), and apply the argument. Pointwise marginal comparison of P to ν_i^(n) and the pair upper-cut/cap/coercivity hypotheses persist with slightly enlarged constants. The resulting centered L¹ bounds imply each factor is bounded at each fixed vertex on these finite supports. Extract a convergent subsequence of all centered potentials; this in fact shows the limiting law is an ordinary positive factorization on those supports and retains the same bounds.

## Scope

This proves the substantive actual-marginal→factor regularity step for the uniform whole-group ambient or translated compatible subgroup cells. A nested asymmetric Bohr version needs localized cross-sifting, convolution baselines and boundary corrections. The comparison only controls normalized reference support; in the corner-free A count one still needs a proof that respects the θ cost of tiny cuts and avoids absolute-grid moment costs for the sparse reference. Deleting exceptional vertices after comparison is compatible with control of A-mass when it shares the original R marginals exactly, but equality need not survive the deletion.
