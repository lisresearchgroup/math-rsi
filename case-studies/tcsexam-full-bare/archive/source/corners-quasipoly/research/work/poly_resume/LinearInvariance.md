# A bound for arbitrary linear translation invariance

Let \(G=\mathbb F_p^d\) and let \(A\subseteq G^2\) be corner-free and invariant under translations by an arbitrary subspace \(L\le G^2\) of dimension \(\ell\). Put \(r=2d-\ell\). If \(A\ne\varnothing\) and \(d>0\), then \(r\ge d/2>0\) and
\[
 |A|/|G|^2\le 3\exp\left(-\frac{\ell^2}{18r}\right).
\tag{1}
\]
In particular an exact invariant direction space of dimension substantially larger than \(\sqrt{d\log(1/\delta)}\) cannot occur. No assumption is needed that the invariant translations are diagonal or preserve a single coordinate role.

Let \(Q=G^2/L\), write \(B\subseteq Q\) for the quotient set, and let \(\phi(d')=[(d',0)]\), \(\psi(d')=[(0,d')]\). The map \(d'\mapsto(\phi(d'),\psi(d'))\) is injective: a nonzero kernel vector gives a corner at every point of \(A\) by invariance. Its image \(D\le Q^2\) therefore has dimension \(d\), giving \(2r\ge d\). For any \(a,b,c\in B\), membership \((b-a,c-a)\in D\) means that at a lift of \(a\), the other two points of the corner belong to the cosets \(b,c\) and hence to \(A\). By corner-freeness, only diagonal triples satisfy that membership.

Choose linear coordinates of \(Q\) and linear equations defining \(D\). Its codimension in \(Q^2\) is \(2r-d\). The indicator tensor \(1_D(b-a,c-a)\) has polynomial degree at most \((2r-d)(p-1)\); each defining linear equation contributes a factor \(1-L_j^{p-1}\). Restrict it to \(B^3\), where it is diagonal and all diagonal values are one. Thus its slice rank is \(|B|\). After reduction modulo the field polynomial in each variable, some one of the three blocks in every monomial has degree at most \((2r-d)(p-1)/3\). Group by such block monomials to upper bound slice rank by three times their count. The mean degree of independent uniform exponents on one \(r\)-block is \(r(p-1)/2\). The gap from this mean to the cutoff is \(\ell(p-1)/6\). Hoeffding bounds the count by \(p^r \exp(-\ell^2/(18r))\). As density is preserved by the quotient, (1) follows.

This applies to any exact invariant set and does not give an invariant proxy for arbitrary corner-free input. It also constrains which translation invariances could survive a positive model or enlargement.

## A stronger exact bound and robust step counts

For the exact invariant case, let \(W=\pi_1(L)+\pi_2(L)\le G\), where \(\pi_i\) are the two coordinate projections. Its dimension is at most \(2\ell\), and all translated \(W^2\) slices are still invariant by \(L\). The slice quotient rank is at most \(2\dim W-\ell\le3\ell\). Apply (1) inside each slice and average to get the stronger ambient-independent bound
\[
 \delta\le 3e^{-\ell/54}.
\tag{2}
\]

There is also a compatible corner count for a prospective invariant proxy. Let \(S\subseteq G^2\) be invariant by \(L\) with density \(\sigma>0\), without assuming it is corner-free, and set \(t=\lceil72\log(6/\sigma)\rceil\). If \(\ell\ge2t\), there is a subspace \(H\le G\) with \(\dim H\ge\ell/2\) such that
\[
 \frac{\#\{(x,y,d'):\ d'\in H\setminus\{0\},\ (x,y),(x+d',y),(x,y+d')\in S\}}{n^2|H|}
 \ge \frac{\sigma}{16p^{2t}}.
\tag{3}
\]

To prove this, let \(T\le L\) be any \(t\)-space and \(W_T=\pi_1(T)+\pi_2(T)\). Each translated \(W_T^2\) slice is invariant by \(T\). For every nonzero-step corner orbit under \(T\) in a slice, delete one point orbit from its three vertices. This produces a corner-free invariant subset while deleting at most one point per original ordered corner, since both types of orbit have size \(|T|\). By (2) the remainder has density at most \(3e^{-t/72}\). Summing over slices, the number of corners with nonzero step in \(W_T\) is at least \(\sigma n^2/2\).

Write \(H_*=\pi_1(L)+\pi_2(L)\), of dimension \(h\). For a projective direction \(a\in\mathbb F_p\cup\{\infty\}\), let \(H_a=(\pi_1+a\pi_2)(L)\) with \(\pi_2(L)\) for infinity, and write \(m_a=\dim H_a\). If some \(m_a<\ell/2\), restrict \(L\) to the kernel of that projection map. This kernel has dimension at least \(\ell/2\), and is a graph of a fixed scalar slope over one of the coordinate projections. Let \(H\) be its one nonzero projection image. Uniform \(t\)-spaces of the kernel yield uniform \(t\)-spaces \(W_T\) of \(H\). A fixed nonzero step in \(H\) has inclusion probability at most \(2p^t/|H|\). Average the preceding orbit count to obtain (3).

Otherwise all \(m_a\ge\ell/2\), and \(h\ge\ell/2\). Choose \(T\) uniformly among the \(t\)-spaces of \(L\). For any nonzero \(d'\), membership in \(W_T\) means \(d'=\pi_1(u)+\pi_2(v)\) for \(u,v\in T\). Independent pairs in \(L^2\) representing \(d'\) number at most \(p^{2\ell-h}\), and each pair lies in \(T\) with probability at most \(4p^{2(t-\ell)}\). Dependent pairs may be represented as \((u,au)\) or \((0,v)\). For each direction \(a\), at most \(p^{\ell-m_a}\) nonzero vectors in \(L\) represent \(d'\) in this way, with probability at most \(2p^{t-\ell}\) of lying in \(T\). Thus
\[
 \Pr(d'\in W_T)\le \frac{4p^{2t}}{|H_*|}1_{H_*}(d')
       +\sum_a\frac{2p^t}{|H_a|}1_{H_a}(d').
\]
Averaging the orbit count shows one of these reference subgroups satisfies (3), since \(4p^{2t}+2(p+1)p^t\le 8p^{2t}\) for \(t\ge1\). All these subgroups have the claimed dimension.

If a proxy \(q\) dominates \(w1_S\), then its triangle density averaged on the compatible \(H^2\) slices is at least \(w^3\sigma/(16p^{2t})\). For an exact corner-free input the same count is at most \(p^{-\ell/2}\). Therefore when \(\ell\ge4t+2\log_p(32/(w^3\sigma))\), the total averaged pair cut discrepancy is at least \(w^3\sigma/(32p^{2t})\). This makes the invariant model compatible with noise-tolerant cut tests as well as exact invariance. Acquiring such a model from arbitrary \(A\) remains open.

## Constant-relative error for actual corner-free sets

Let \(f=1_A\) for an actual corner-free set of density \(\delta\), and let \(a_L=\mathbb E_{v\in L}f(\cdot+v)\). Put \(e_L=\mathbb E|f-a_L|^2\). Retain the \(L\)-orbits whose occupancy is strictly greater than \(2/3\), and complete each retained orbit. The resulting invariant set is corner-free. Indeed a prospective corner in its completion has all three point orbits above the threshold. Translating all three points by a common uniform element of \(L\) gives probability strictly less than one of hitting the union of the three missing-membership events. A translation with all three actual points would contradict corner-freeness.

In any discarded orbit of occupancy \(q\le2/3\), the conditional squared residual \(q(1-q)\) is at least one third the occupied mass. Thus the completed invariant set has density at least \(\delta-3e_L\). Equation (2) yields
\[
 \delta-3e_L\le 3e^{-\ell/72}.
\tag{4}
\]
This tolerates constant-relative holes and does not need exponentially accurate comparison. In particular the Fourier energy of \(1_A\) outside \(L^\perp\) is at least \((\delta-3e^{-\ell/72})/3\), by Parseval.

For any direction \(v\in G^2\), let
\[
 \beta(v)=\frac12\mathbb E_{c\in\mathbb F_p}\|f(\cdot+cv)-f\|_{L^1(G^2)}.
\]
If \(v_1,\ldots,v_t\) are independent and span \(L\), then \(e_L\le\sum_{j=1}^t\beta(v_j)\). In fact a uniform \(v\in L\) acts by independent uniform coefficients, and the triangle inequality bounds the average first difference by the sum of the coordinate averages. Its left side equals \(2e_L\) by computing the mismatch probability in each orbit. Take \(t=\lceil72\log(6/\delta)\rceil\). If \(t\le2d\), the directions with \(\beta(v)<\delta/(6t)\) have span of dimension less than \(t\), by (4) applied to any purported independent family of size \(t\). If \(t>2d\) the conclusion is immediate. Over \(\mathbb F_2\), \(\beta(v)\) is half the directed boundary at the single shift \(v\), so the allowable single-shift threshold is \(\delta/(3t)\). The directions can move both coordinates arbitrarily. This strengthens the threshold in the binary case relative to [directional boundary packing](../bridge_zero/DirectionalBoundaries.md), with a different absolute constant in the subgroup size.

The remaining difficulty is finding low-variation directions of high rank, or using their absence quantitatively. Independent thinning of previously structured exact sets can produce a large residual even inside the correct orbit factor.
