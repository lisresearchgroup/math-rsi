# Two-window optimality forces a smoothed law to spread

Let \(F\) be an exact factor optimum on the box \(U\times V\), with reference \(S\) and tilt \(M\) as in [Weighted Localization](../density/weighted-localization.md). Fix nonempty \(C,D\) and test all translated child boxes
\[
  E_{a,b}=(a+C)\times(b+D),
  \qquad a\in U-C,\ b\in V-D.
\]
As in the overlapping-cover calculation, the child input includes just the part lying inside the old box. Set \(K=|U-C|\,|V-D|\), \(N=|U|\,|V|\) and let \(\Pi\) be uniform on the center rectangle. The laws
\[
 R(a,b)=\frac{S(E_{a,b})}{|C||D|},\qquad
 T(a,b)=\frac{M(E_{a,b})}{|C||D|}
\]
are precisely the old laws smoothed independently by uniform \(-C,-D\). They have total mass one because every point is covered exactly \(|C||D|\) times. The bound below does not need matching marginals.

If every tested child has \(F_{\rm child}\le e^gF\) with \(g\ge0\), then
\[
 \sum_{a,b}\Pi(a,b)^{\theta}R(a,b)^{1-\theta}
 \ge e^{-g}(N/K)^\theta .
\tag{1}
\]
Indeed the inherited law on a positive child gives
\[
 M(E_{a,b})\le e^g
 \left(\frac{|C||D|}{N}\right)^\theta S(E_{a,b})^{1-\theta}.
\]
Normalize by \(|C||D|\) and sum to get (1). Equivalently the maximum available log gain is at least
\(\theta[D_{1-\theta}(R\|\Pi)-\log(K/N)]\), for the order-\((1-\theta)\) Rényi divergence. Thus the terminal no-gain condition controls the entire smoothed law, not just its marginal window masses.

## Quantitative consequences

Write \(p=1-\theta\), \(\gamma=e^g(K/N)^\theta\). For any event \(E\) that witnesses TV between \(R,\Pi\), binary Jensen bounds the left side of (1) above by
\[
 \Pi(E)^{1-p}R(E)^p+\Pi(E^c)^{1-p}R(E^c)^p .
\]
As a function of \(R(E)\) this has maximum 1 at \(R(E)=\Pi(E)\) and second derivative at most \(-p(1-p)\), since both factors of the form \(x^{p-2}\) are at least one and \(\Pi(E)^{1-p}+\Pi(E^c)^{1-p}\ge1\). Thus
\[
 \|R-\Pi\|_{\rm TV}
 \le \sqrt{\frac{2}{p}\left(\frac g\theta+\log(K/N)\right)}.
\tag{2}
\]
The pointwise inequality \(T\le\gamma\,\Pi^\theta R^p\) also gives
\[
 \|T-\Pi\|_{\rm TV}\le\gamma-1+\|R-\Pi\|_{\rm TV}.
\]
For the second inequality, \(\sum \Pi^\theta R^p\le1\), and the positive part of \(\Pi^\theta R^p-\Pi\) is bounded by the positive part of \(R-\Pi\).

In regular Bohr boxes and small \(C,D\), \(\log(K/N)\) is just the regularity enlargement error. This extra terminal condition detects the slow interval bias of [the asymmetric repair obstruction](AsymmetricGeometryObstruction.md) when tested at small relative widths on both axes. The same sign cut still has a fixed excess after a smoothing supported away from most of the sign boundary. Consequently some child has positive gain of order \(\theta\) if both enlargement errors are sufficiently small.

For arbitrary rare rectangles the elementary implication of (2) is only an absolute discrepancy bound for the smoothed law. To convert it to relative control at the \(\exp[-O(a^3)]\) graph cutoff using the displayed estimate alone would need a much smaller gain threshold than the polynomial iteration can afford. The comparison also needs the observable cut to persist under smoothing or a way to extract a smoothed obstruction from an actual graph witness. This is an additional terminal condition and a specific next geometric bridge, rather than a local product-factor repair.
