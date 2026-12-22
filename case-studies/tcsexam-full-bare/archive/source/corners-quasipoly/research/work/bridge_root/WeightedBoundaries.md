# Weighted directional boundaries and Fourier nonconcentration

This is a probability-law extension of [connected translation packing](../bridge_zero/DirectionalBoundaries.md). Let \(A\) be corner-free in \(G^2\), expressed in coordinates \((x,s)\) with \(s=x+y\). Let \(P\) be any law supported on it, \(U\) uniform, and \(a=D(P\|U)\). For \(g\in G\), put \(d_P(g)=\|(\tau_g)_*P-P\|_{\rm TV}\), where \(\tau_g(x,s)=(x+g,s)\). If \(S,T\subseteq G\), \(S\ne\varnothing\), \(0\in T\), and \(S-S\subseteq T\cup(-T)\), then any tree on \(T\) rooted at zero satisfies
\[
 \bigl(1-\sum_{u\to v}d_P(v-u)\bigr)\log|S|\le a+\log2.
\tag{1}
\]

Use maximal coupling separately along each tree edge. Start with \(E_0\) sampled from \(P\). Given the parent \(E_u\), sample \(E_v\) from a conditional version of a maximal coupling of \(\tau_{v-u}E_u\) and an output with law \(P\). Each node has law \(P\), and the edge equality \(E_v=\tau_{v-u}E_u\) fails with probability \(d_P(v-u)\), regardless of dependencies elsewhere in the tree. On acceptance of every edge, the starting pair is in the core whose first coordinate can be shifted by all of \(T\) without leaving its own fiber. The core has at most \(|G|^2/|S|\) points: in each row the translates \(s+S\) indexed by retained colors are disjoint by the exact crossed-corner test. The event version of relative entropy gives (1).

In particular set \(M=\lceil\exp(2(a+\log2)+1)\rceil\). The shifts with \(d_P(g)<1/(4M)\) generate a subgroup of order less than \(M\). If adjoining generators first reached order at least \(M\), the union of initial cosets in the construction in [DirectionalBoundaries.md](../bridge_zero/DirectionalBoundaries.md) has size between \(M\) and \(2M-2\). A tree on it has fewer than \(2M\) low-cost edges. Then the coefficient of the logarithm in (1) is greater than \(1/2\), a contradiction. This applies to the actual tilted law of a factor optimum, regardless of whether it shares uniform marginals. It does not give a reason for such a law to have many low-cost shifts.

## Plain Fourier consequence

For the uniform indicator write \(f_s(x)=1_{A}(x,s-x)\), and let \(W_\chi=\mathbb E_s|\widehat f_s(\chi)|^2\) in normalized Fourier conventions. Parseval gives \(\sum_\chi W_\chi=\delta\) and
\[
 b(g)=\sum_\chi W_\chi(1-\Re\chi(g)).
\]
If a set \(\Lambda\) of \(k\) characters captures all but \(\delta^2/64\) of this energy, every \(g\) with \(|1-\chi(g)|\le\sqrt\delta/8\) for all \(\chi\in\Lambda\) has \(b(g)\le \delta^2/128+\delta^2/32<\delta^2/8\). Thus all such \(g\) belong to the subgroup of size less than \(\lceil2/\delta\rceil\) proved in the connected packing argument. Partition the \(k\) phase circles into \(O(1/\sqrt\delta)\) arcs per character. A largest joint cell of \(G\), translated by one of its points, lies in this Bohr set. Hence
\[
 \log|G|\le O\big((k+1)(1+\log(1/\delta))\big).
\]
In particular a hypothetical high-rank high-density input has significant sum-fiber Fourier energy outside every small character list. This applies in cyclic as well as elementary groups. The unresolved alternative is dispersed Fourier energy, which is compatible with the random-role fixtures and is not itself a lower corner count.
