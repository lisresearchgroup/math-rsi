# Noise-robust full-hull comparison on compatible subgroup slices

This is a conditional quantitative result for arbitrary finite abelian groups. It compares an exact corner-free input with a scaled full arithmetic hull in pair cut discrepancies. It permits constant-proportion thinning noise and does not require small Fourier residual energy of the indicator.

Write \(n=|G|\), let \(A\subseteq G^2\) be corner-free of density \(\delta_A>0\), and let \(S=\{(x,y):x\in X,\ y\in Y,\ x+y\in Z\}\) be any full arithmetic hull of density \(\delta_S\ge \delta_A\). Containment of \(A\) is unnecessary. Choose \(0<\rho\le1\), and write
\[
a=1+\log(1/\delta_A)+\log(1/\rho).
\]
There are absolute constants \(C,D>0\) with the following property. If \(\log n\ge C a^{13}\), the invariant factors of \(G\) specify a subgroup \(H\) for which an explicit averaged cut discrepancy of \(A\) from \(\rho S\) must be at least \(\exp(-D a^{13})\). The subgroup is either the largest cyclic factor or an elementary abelian subgroup of the full invariant-factor rank. The argument uses separate roles on each subgroup slice and works also in even groups.

## The actual discrepancy

For a fixed \(H\), work on each slice \((b+H)\times(c+H)\), with third role \(b+c+H\). Every individual pair \((x,y)\) determines its third role \(z=x+y\), and the analogous statement holds for each pair of roles. Let \(g_{i,A},g_{i,S}\) be the 0/1 edge masks of the actual slice and its full hull template on the three pairs. The cut norm here is
\[
 \|f\|_{\square,H}
 = \max_{U,V} \bigl| |H|^{-2}\sum_{x\in U,y\in V} f(x,y)\bigr|,
\]
where \(U,V\) are arbitrary subsets of the relevant role cosets. Let \(\epsilon_H\) be the uniform average over the pairs of slice cosets of the sum of the three norms of \(g_{i,A}-\rho g_{i,S}\).

For any set \(T\subseteq G^2\), define \(c_H(T)\) as the number of its ordered corners including zero steps with increment in \(H\), divided by \(n^2|H|\). This is the slice average of the graph triangle probability. A triangle on the three roles corresponds to base \((x,y)\) and arms with \(d=z-x-y\). Telescoping its three edge factors, one term at a time, proves
\[
 |c_H(A)-\rho^3c_H(S)|\le\epsilon_H.\tag{1}
\]
For each term, condition on the third role in that slice. The two other edge factors then become a product test in the first two variables, taking values in \([0,1]\). Its bound by the cut norm follows by layer cake. Exact corner absence gives \(c_H(A)=\delta_A/|H|\).

## Compatible subgroup with quantitative local count

Write the nontrivial invariant factors as \(m_1\mid\cdots\mid m_r=M\).

If \(\log M\ge C_0a^{12}\) for a sufficiently large absolute constant, choose the cyclic subgroup \(H\) of order \(M\). At least \(\delta_S/2\) of its coset-pair slices have hull density at least \(\delta_S/2\). A full hull restricts to a full hull after translating the slice. The cyclic ordered-corner bound in [HullHoles.md](../next_cyclic/HullHoles.md) gives \(c_H(S)\ge\exp(-D_0a^{12})\) for an absolute \(D_0\). This lower bound averages ordered nonzero corners. Enlarge \(C_0\) so that the size-gate constant is met and \(\delta_A/M\le(\rho^3/2)\exp(-D_0a^{12})\). This is possible because \(\log(1/\rho)\le a\). Substitution into (1) gives the asserted discrepancy in this branch.

Otherwise \(\log M<C_0a^{12}\). Take a prime \(p\mid m_1\) and \(H\cong\mathbb F_p^r\) in \(G\). Let \(k=\lceil400a\rceil\). The original size gate forces \(r\ge4k\) for \(C\) large enough, since \(\log n\le r\log M\). In particular \(k\ge50\log(16/\delta_S)\). In a good \(H^2\) slice of density at least \(\delta_S/2\), fix any \(k\)-dimensional subspace \(L\le H\), then inspect its coset-pair slices. The weighted slice-rank argument in [FullSupportRank.md](../resume_root/FullSupportRank.md) bounds the number of bases having no alternate representation in each full hull by \(4|L|^2e^{-k/50}\). An alternate representation gives a nonzero corner with increment in \(L\). Summing that unique-base bound over these slices, and using \(k\ge50\log(16/\delta_S)\), gives at least \(\delta_S|H|^2/4\) base/increment pairs with increments in \(L\). A uniformly random \(k\)-space \(L\) contains each nonzero increment with probability \((p^k-1)/(|H|-1)\). Thus the normalized number of nonzero corners in the good slice is at least \(\delta_S/(8p^k)\). Averaging good slices gives
\[
 c_H(S)\ \ge\ \delta_S^2/(16p^k).
\]
The choices \(r\ge4k\), \(k\ge400a\), and \(p\ge2\) imply \(\delta_A/|H|\le \rho^3\delta_S^2/(32p^k)\). Hence \(\epsilon_H\ge\rho^3\delta_S^2/(32p^k)\) by (1). This is \(\ge\exp(-D a^{13})\) since \(k=O(a)\) and \(\log p\le\log M<C_0a^{12}\).

## Meaning of the cut metric and its missing input

For a fixed candidate hull \(S\), independently keeping each point with probability \(\rho\) has expected \(\epsilon_H=O(|H|^{-1/2})\) for any chosen \(H\). In each pair graph on a slice, projected edge locations are injective functions of the original points, so the edge errors are independent centered bounded variables. For any prescribed cut the tail at deviation \(t\) is at most \(2e^{-2t^2|H|^2}\), by Hoeffding. Union-bound over at most \(4^{|H|}\) cuts, then integrate the resulting tail. Average over the slices and pairs. The degree of dispersal of Fourier energy in the sampled input places no restriction on this estimate. For the selected subgroup above, the size margins can make this expected error smaller than the asserted lower cut bound. In the rank branch compare \(p^{-r/2}\) to \(\rho^3\delta_S^2/p^k\), and in the cyclic branch use \(M\ge\exp(C_0a^{12})\).

This does not produce a template for arbitrary exact corner-free \(A\). The remaining input is a compatible full hull and scale whose projection discrepancies on the selected slices are small on the stated exponential scale, or a way to obtain the same contradiction without such a template. A weak global pair estimate alone does not control the normalized slice average.
