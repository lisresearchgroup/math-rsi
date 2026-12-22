# Compatible cyclic and prime-space proxy tests for all finite abelian groups

Let \(G\) be finite abelian with invariant factors \(m_1\mid\cdots\mid m_r=M\), all nontrivial. Let \(C\le G\) be the largest cyclic factor, and for a prime \(p\mid m_1\) let \(E\le G\) be a subgroup isomorphic to \(\mathbb F_p^r\). Let \(q:G^2\to[0,1]\) dominate \(w1_S\) for density \(\sigma>0\) and \(0<w\le1\). On translated pairs of cyclic \(C\)-cosets, suppose every slice of \(S\) is a hull with a [periodic joint condition](PeriodicCyclicProxy.md) of period at most \(Q_0\). On translated pairs of \(E\)-cosets, suppose every slice of \(S\) is a hull with [polynomial joint conditions or a Boolean matrix mask](PolynomialHullCount.md), with total polynomial degree at most \(D\) or field-rank at most \(R_0\). Local coordinates and all individual masks may differ from slice to slice.

Put
\[
 a=1+\log(1/\sigma)+\log(1/w),\qquad
 B_1=a^{12}+\log(1+Q_0),\qquad B_2=a+D+\log(1+R_0).
\]
There are absolute constants such that if \(\log|G|\ge C_1 B_1B_2\), one of \(C,E\) has sum of averaged compatible slice pair cut discrepancies between \(q\) and any exact corner-free \(A\) at least \(\exp(-C_2 B_1 B_2)\).

At least a \(\sigma/2\) fraction of the translated slice pairs for each subgroup has \(S\)-density at least \(\sigma/2\), since the ordinary slice densities average to \(\sigma\). If \(\log M\ge C_3B_1\), apply the cyclic count in all these cyclic slices and average. The resulting lower triangle density from \(q\) is at least \(\exp(-C_4B_1)\), where the loss includes \(w^3\), \(Q_0^{-3}\), and the good-slice fraction. Choose \(C_3\) large enough that the zero-step contribution \(\delta_A/M\) is at most half that bound. Telescoping on each slice gives the discrepancy.

If \(\log M<C_3 B_1\), then \(r\ge \log|G|/(C_3B_1)\) and \(\log p<C_3B_1\). Choose a common integer \(k=O(B_2)\) above the dimension gates for either the polynomial or the rank proxy on each good \(E\)-slice. Enlarge \(C_1\) so that \(r\ge4k\) and \(p^{r-k}\ge 32/(w^3\sigma^2)\) uniformly, using \(p\ge2\). The average triangle density of \(q\) is at least \(w^3\sigma^2/(16p^k)\) and its difference from the zero-step contribution \(\delta_A/p^r\) is at least half this lower bound. Since \(k\log p=O(B_1B_2)\), this yields the asserted discrepancy by the same slice telescoping.

The unused subgroup premise can be omitted once the invariant factors specify the applicable branch. This result supplies conditional all-group coverage at explicit costs. Obtaining one sufficiently accurate proxy on the relevant same slices for an arbitrary input remains open.
