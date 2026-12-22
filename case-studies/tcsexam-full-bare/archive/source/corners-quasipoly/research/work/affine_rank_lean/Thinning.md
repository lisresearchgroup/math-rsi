# Thinning limits universal full-coset extraction

Let \(G\) be a finite group of cardinal \(n\ge2\), and let \(A\subseteq G^2\) be corner-free. Independently retain each point with probability \(1/2\) to form \(A'\). This preserves corner-freeness. With probability at least \(1/2\), the retained size is at least \(|A|/2\), by the symmetry of the binomial distribution.

Every subgroup admits a generating list of length at most \(\lfloor\log_2 n\rfloor\): whenever the current generated subgroup is proper inside the chosen subgroup, adjoining any element outside it at least doubles its size. Padding with identities gives at most \(n^{\lfloor\log_2 n\rfloor}\) lists. Each subgroup has at most \(n\) affine translates, and there are at most \(n\) colors. Thus the number of candidate pairs of a color and an affine coset is at most \(n^{2+\lfloor\log_2 n\rfloor}\). A designated affine coset of size \(M\) in one fiber survives with probability at most \(2^{-M}\). For \(M= \lceil 4(\log_2 n+1)^2\rceil\), a union bound makes the probability of any full surviving coset smaller than \(1/2\). There is consequently a corner-free \(A'\subseteq A\) of at least half the size and with all affine pieces in all fibers smaller than \(M\).

In particular, suppose for every corner-free \(B\) of logarithmic density deficit \(b\) one could select one affine coset per occupied fiber, inside that fiber, retaining at least \(|B|\exp(-C(b+1)^{300})\) points in aggregate. Apply this to \(B=A'\). Its deficit satisfies \(b\le a+\log 2\), and all the selected pieces together contain fewer than \(nM\) points. It follows that
\[
 \log n \le a+\log 2+C(a+\log 2+1)^{300}+\log M.
\]
Since \(\log M=O(\log(\log n+1))\), it can be absorbed into a constant multiple of the other terms. This extraction claim thus needs enough strength to imply \(\log n=O((a+1)^{300})\) directly, faster than the official logarithmic threshold of degree 600. The same analysis applies to selection promising a retained fraction separately in each fiber. It puts no such restriction on a step applied only after saturating the set, or to a law or approximate certificate that need not be supported inside individual original fibers.

## Binary low-degree support analogue

For \(G=\mathbb F_2^d\), a nonzero reduced multilinear function of degree at most \(D\) has support of size at least \(2^{d-D}\). This follows by splitting on one variable. If it is absent the support size doubles from dimension \(d-1\). If it has nonzero coefficient polynomial \(h\), each point where \(h\) is nonzero produces a nonzero value on at least one of the two lifts, and \(h\) has degree at most \(D-1\).

There are \(2^{M_D}\) possible polynomials, where \(M_D=\sum_{j\le D}\binom dj\). For \(D\le d/8\), the binomial estimate \(M_D\le2^{d h_2(1/8)}\), with \(h_2(1/8)<7/8\), gives \(M_D+d\ll 2^{d-D}\). The same independent half-thinning, taking a union over polynomials and colors, therefore eliminates every such nonzero polynomial support certificate in every fiber with probability tending to one as \(d\) grows. This fact alone excludes no density at which arbitrary corner-free inputs exist. It explains why selecting exact low-degree supports for all corner-free inputs cannot be treated as a generic density-preserving regularization.
