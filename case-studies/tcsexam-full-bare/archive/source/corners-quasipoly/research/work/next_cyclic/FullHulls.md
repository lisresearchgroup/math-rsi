# Quantitative full arithmetic hull bounds in cyclic and finite abelian groups

Let \(A=\{(x,y):x\in X,\ y\in Y,\ x+y\in Z\}\) be a nonempty corner-free full arithmetic hull of density \(\delta=|A|/|G|^2\). The [local one-dimensional argument](LocalRoth.md) supplies an absolute \(C\) with
\[
 \log |G|\le C(1+\log(1/\delta))^{12}\quad\text{if \(G\) is cyclic},
\]
and the corresponding power \(13\) works for all finite abelian \(G\) by combining it with the [uniform-prime rank estimate](../resume_root/FullSupportRank.md). The subgroup choices below are unrelated to the subgroup-coset-fiber subclass. A full arithmetic hull can have noncoset fibers, and an affine-fiber set can have holes in its arithmetic hull.

## Cyclic case

On some diagonal \(y=x+t\), the set \(S=\{x:(x,x+t)\in A\}\) has density at least \(\delta\), by averaging. If \(x,x+d,x+2d\in S\) and \(2d\ne0\), then
\[
 (x,x+t),\quad (x+2d,x+t),\quad (x,x+t+2d)
\]
is a corner in \(A\). The last diagonal point supplies the shifted individual coordinates and the middle point supplies their required sum \(2x+t+2d\). This uses all three of the full-hull membership conditions.

Write \(G=\mathbb Z/n\mathbb Z\), and assume \(n\ge8\), since smaller \(n\) are covered by the absolute constant. Let \(m=\lfloor n/4\rfloor\). Some translate of the arc to positions \(0,\ldots,m-1\) contains \(S\) with relative density at least \(\delta\). The preimage \(S'\subseteq\{0,\ldots,m-1\}\) is free of nontrivial integer progressions because any such step satisfies \(0<|2d|<n\). In the odd cyclic group of order \(M=2m+1\), the same labels remain progression-free. Indeed an equality of the form \(a+c=2b\) modulo \(M\), with \(a,b,c\) in this arc, is equality in \(\mathbb Z\) since \(|a+c-2b|\le2m-2<M\). The density of \(S'\) there is at least \(\delta/3\), and \(M\) is an absolute constant fraction of \(n\). Apply the local progression-free bound and absorb the additive constants.

This argument covers even cyclic groups without detecting two-torsion on the original diagonal. The crossing also agrees with the already checked Lean full-support progression lemma (`../resume_arithmetic/DiagonalHoles.lean`) in odd doubling-injective groups.

## Arbitrary finite abelian \(G\)

Take invariant factors \(m_1\mid m_2\mid\cdots\mid m_r\) all at least two. For each subgroup \(H\le G\), slicing the two grid coordinates into translates of \(H\) has a slice of relative density at least \(\delta\). Translate that slice to \(H^2\). It is corner-free and is again a full hull, because it uses the restrictions of \(X,Y,Z\) to the two named coordinate cosets and their sum coset. These density-preserving choices can be made separately for each subgroup.

There is a cyclic subgroup of order \(m_r\). The cyclic result gives \(\log m_r\le C(1+\log(1/\delta))^{12}\). A prime \(p\mid m_1\) gives an elementary abelian subgroup of rank \(r\). The rank estimate for exact full arithmetic supports gives \(\delta\le4\exp(-r/50)\), hence \(r=O(1+\log(1/\delta))\) uniformly in \(p\). Finally \(\log |G|\le r\log m_r\). The trivial group is immediate.

The unrestricted official theorem still needs a valid argument passing from arbitrary fiber support to a setting where the three membership conditions suffice, or a different corner count.
