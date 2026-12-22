# One-sided marginal repair with a sum gap

Let \(G\) be a finite abelian group, and let \(S\) be in the product-law closure on the plane \(x+y=z\). Let \(R\) be its same-third-law Cayley comparator: sample \(z\sim S_Z\), then choose \(x\) uniformly and set \(y=z-x\). Assume that the first two marginal densities of \(S\) are **at most** \(1+\epsilon\) relative to uniform. No pointwise lower bound is needed. Let \(d\in(0,1]\) be the Fourier gap of \(S_Z\), or the cut expansion as in [SpectralGapRepair.md](../bridge_flat/SpectralGapRepair.md).

For any \(\eta\in(0,1]\), assume
\[
 \epsilon\le10^{-14}d^6\eta^3.
\tag{1}
\]
Let \(M_0\) have the same three marginals as \(S\). For \(0<a\le1\) with \(\eta/a<1\), there is a product cut \(T\) inside the third marginal support such that
\[
 S(T^c),M_0(T^c)\le (1+\epsilon)\eta/a,
 \qquad
 \frac{S}{R}\bigg|_T\le \frac{e^{4a}}{1-\eta/a}.
\tag{2}
\]
A lower comparison is available after a further small product trim. In particular this result needs only a polynomial tolerance in the gap, the desired log-likelihood error, and the discarded mass. It uses the actual conditional third law of the reference to which it is applied.

## The bounded additive score

First assume positive factors on the third support. Write
\[
 \log(S/R)=h(x)+k(y)+l(z)
\]
and shift constants so \(h,k\) have uniform medians zero. Then
\(l(z)=-\log\mathbb E_{R\mid z} e^{h+k}\).
Put \(\lambda=d^2\eta\), \(q=\lambda/10000\), and \(K=20000/\lambda\).
Let \(L\) be the larger of the two least absolute quantiles capturing uniform mass \(1-q\) for \(h,k\). Set
\[
 C=2L+1,\qquad B_0=K(L+1).
\]
Clip each of \(h,k\) to \([-B_0,B_0]\), obtaining \(h_0,k_0\). Clip \(l\) to \([-C,C]\), obtaining \(l_0\). Write \(w=h_0+k_0+l_0\), \(r=S/R\), and
\[
 A=\mathbb E|h_0|+\mathbb E|k_0|.
\]
The clipped first two factors still have median zero. Also \(A\ge qL\), since if \(L>0\) at least one of the two absolute value distributions has probability at least \(q\) at or above its defining quantile, and \(B_0>L\).

Conditional on any \(z\) under \(R\), each of \(X,Y\) is uniform, so the event \(E=\{|h|,|k|\le L\}\) has probability at least \(1-2q\). Normalization gives \(l(z)\le 2L-\log(1-2q)\le C\). Put \(B=\{z:l(z)<-C\}\), the only set where \(l\) is clipped. There \(S(E\mid z)\le e^{-1}\), so
\[
 S_Z(B)\le \frac{S(E^c)}{1-e^{-1}}
 \le 8q
\tag{3}
\]
using the marginal cap and \(\epsilon\le1\).

Let \(F\) be the union of the rows on which either first factor is actually clipped. Then \(R(F)\le A/B_0\) and \(S(F)\le(1+\epsilon)A/B_0\), by summing each marginal tail on its saturated clipped value.

## Coercive payoff after clipping

Write \(\psi(u)=u^2/(1+u)\) for \(u\ge0\), an increasing convex function. If signs match and \(|g|\ge |w|\) for \(g=h+k+l\), then
\[
 (r-1)w=(e^g-1)w\ge \psi(|w|).
\tag{4}
\]
Indeed \(|e^g-1|\ge 1-e^{-|g|}\ge |g|/(1+|g|)\).

The common symmetric clip is odd, nondecreasing and 1-Lipschitz. Thus \(h_0+k_0\) has the sign of \(h+k\) unless it is zero, and its absolute value is at most \(|h+k|\), by applying the clip to \(h\) and \(-k\). On \(B^c\), inequality (4) holds whenever no first factor was clipped. It also holds when \(|w|>C\), because then the clipped and raw first-two sums have the same sign as \(w\), and adding the unchanged \(l\) preserves sign and only increases the absolute value when replacing the clipped sum by the raw sum. In the exceptional part \(F\cap B^c\) with \(|w|\le C\), the difference between the left side of (4) and \(\psi(|w|)\) is at least \(-C(r+2)\).

On \(B\), the only possible negative contributions to \((r-1)w\) are the following.

- If \(w>0\) and \(g<0\), the payoff is at least \(-(|h_0|+|k_0|)\), since \(l_0=-C\). Under \(R\) its cost sums to at most \(S_Z(B)A\) by conditional uniformity.
- If \(w<0\) and \(g>0\), then \(h+k>C\), hence \(h_0+k_0\ge0\) and \(w\ge-C\). At least one first factor was clipped, as otherwise \(w\ge g\). Its cost integrated under \(R\) is at most \(CS(F)\).

Combining all regions and using \(C/B_0\le2/K\) therefore gives
\[
 \mathbb E_R(r-1)w
 \ge \mathbb E_R 1_{B^c}\psi(|w|) -(8q+12/K)A .
\tag{5}
\]

To estimate the positive term, put \(u=h_0-\mathbb E h_0\), \(v=k_0-\mathbb E k_0\), and \(A_c=\|u\|_1+\|v\|_1\). Median zero implies \(A_c\ge A\). The bipartite coarea bound gives \(\mathbb E_R|u+v|\ge d A_c/2\). Removing \(B\) costs at most \(S_Z(B)A_c\) by the conditional uniform marginals, at most \(d A_c/4\) by (3) and the choice of \(q\). For every fixed good \(z\), \(u+v=w-\mathbb E_R[w\mid z]\), so \(\mathbb E_R[|w|\mid z]\ge \frac12 \mathbb E_R[|u+v|\mid z]\). Jensen applied with value zero on \(B\) gives
\[
 \mathbb E_R 1_{B^c}\psi(|w|)\ge \psi(dA/8).
\tag{6}
\]

On the other hand the \(l_0\) term makes no contribution to the payoff because the third marginals coincide. A probability density bounded above by \(1+\epsilon\) has \(L^1\) distance at most \(2\epsilon\) from uniform, so
\[
 \mathbb E_R(r-1)w\le4\epsilon B_0 .
\tag{7}
\]
If \(A\ge\eta\), (6) satisfies \(\psi(dA/8)/A\ge\lambda/72\); subtracting \(8q+12/K\) leaves more than \(\lambda/100\). But \(A\ge qL\), \(q\le\eta\le A\) imply \(4\epsilon B_0\le 8\epsilon K A/q\), smaller than \(\lambda A/100\) already under \(\epsilon\le10^{-12}\lambda^3\). This contradiction proves \(A<\eta\).

## Product trim and closure

Take \(T=\{|h|\le a, |k|\le a\}\) on the third support. The marginal mass outside is at most \((1+\epsilon)A/a\) under both laws, since \(B_0\ge a\). For every \(z\) the conditional uniform mass of \(T\) is at least \(1-A/a\), so normalization yields \(l(z)\le 2a-\log(1-A/a)\). On \(T\), this gives the upper bound (2).

For a lower comparison, if \(l(z)<-2a-\gamma\) for \(\gamma>0\), then \(S(T\mid z)\le e^{-\gamma}\). Exclude these third vertices at cost at most \(S(T^c)/(1-e^{-\gamma})\) under either law. On the remainder \(S/R\ge e^{-4a-\gamma}\).

For a product closure law, restrict positive product approximants to the exact third support and normalize. Their first two marginal upper bounds and Fourier gap converge to those of \(S\); the cut expansion also converges as a minimum over finitely many cuts, when it is used. Condition (1) gives slack with respect to the positive-factor proof. On the fixed finite group, take a subsequence with stabilized coordinate cuts and pass the pointwise ratio inequalities to the limit. The mass bounds only use the corresponding individual marginal tail probabilities, so pass to every companion \(M_0\) with the same limiting marginals. The construction applies irrespective of corner-freeness, and it leaves open how to guarantee a gap for a compatible selected cell.
