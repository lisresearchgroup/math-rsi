# Fixed-marginal entropy gain in arbitrary finite abelian groups

Let \(G\) be finite abelian, \(n=|G|\), \(U\) uniform on the additive plane, and \(P\) any probability law supported on a corner-free subset \(A\). Put \(E=D(P\|U)\). There are absolute constants \(C_1,C_2>0\) such that
\[
 \log n\ge C_1(1+E)^{13}
 \quad\Longrightarrow\quad
 D(P\|S)\ge\exp[-C_2(1+E)^{13}]
\tag{1}
\]
for every \(S\) in the closure of the product laws on the same plane. In particular the maximum-entropy law with the three given \(P\) marginals increases entropy by at least the right side of (1). Power 12 suffices for cyclic groups and for odd-order groups with the global odd-order count.

## Cyclic and odd-order local estimate

Assume \(D(P\|U),D(P\|S)\le J\), with \(S\) positive. The masked score-model proof in [CyclicWeightedCodegree.md](CyclicWeightedCodegree.md) or [OddWeightedCodegree.md](OddWeightedCodegree.md), applied to the whole \(P\)-support as its initial event, gives \(n^3\exp[-O((1+J)^{12})]\) base and nonzero step pairs. Their bases belong to \(A\), and their two arms have individual \(S\)-atom masses at least \(n^{-2}e^{-O(J+1)}\). This part precedes the marginal normalization and requires no support assumptions for the individual marginals.

At least one arm of each such pair is a hole of \(A\), by corner-freeness. A specified hole can come from at most \(2(n-1)\) base and step pairs, since the orientation and step recover the base. Therefore there are at least \(n^2\exp[-O((1+J)^{12})]\) distinct holes with the same atom floor. Summing gives \(S(A^c)\ge\exp[-O((1+J)^{12})]\). Data processing to the event \(A\) gives \(D(P\|S)\ge-\log S(A)\ge S(A^c)\). To get the local claim with \(J=1+E\), first dispose of \(D(P\|S)\ge1\), then apply the estimate with that \(J\).

If \(S\) is a limit of positive laws, (1) passes to the limit when all atoms of \(S\) on \(\operatorname{supp}P\) are positive, by continuity of their finitely many logarithms. Otherwise \(D(P\|S)=+\infty\).

## Compatible slicing and the rank alternative

For a subgroup \(H\le G\), partition the additive plane into compatible pairs of \(H\)-cosets. Write \(P_Q,S_Q,U_Q\) for the laws of the cell label and \(P_B,S_B,U_B\) for the conditional laws in a positive-\(P\) cell \(B\). Chain rules give
\[
 \mathbb E_{B\sim P_Q}D(P_B\|U_B)\le E,\qquad
 \mathbb E_{B\sim P_Q}D(P_B\|S_B)\le D(P\|S).
\]
An \(H^2\) translation identifies \(U_B\) with the uniform law, \(S_B\) with a product law, and the conditional support with a corner-free subset. If \(D(P\|S)\ge1\), (1) already holds. Otherwise at least half the \(P_Q\)-mass lies in cells with both conditional divergences at most \(J=4(E+1)\).

Take invariant factors \(m_1\mid\cdots\mid m_r\), with \(m_1\ge2\). If \(\log m_r\ge C(1+J)^{12}\) with the local cyclic constant, use a cyclic subgroup of order \(m_r\). Each good cell has \(D(P_B\|S_B)\ge\exp[-C'(1+J)^{12}]\), by the first step. Average this bound in the chain rule.

Otherwise \(r\ge\log n/[C(1+J)^{12}]\). Choose a prime \(p\mid m_1\), so \(G\) contains an elementary abelian subgroup of rank \(r\) over \(p\). A sufficiently large ambient constant gives \(r\ge k=\lceil300(J+1)\rceil\). On each good cell the entropy bound in [ProductRankHoles.md](../resume_newbridge/ProductRankHoles.md) gives \(D(P_B\|S_B)\ge(16p^{2k})^{-1}\). Since \(\log p\le\log m_r\le C(1+J)^{12}\), this is at least \(\exp[-O((1+E)^{13})]\). Averaging gives (1) for all groups. This step relies on conditional entropy and makes no assertion about the density of resulting steps within the entire group.

## Exact common marginals

The maximum-entropy law \(S_*\) with the three prescribed marginals exists by compactness. Mix the prescribed marginals with those of uniform \(U\) and take maximum-entropy solutions of the perturbed identities. At each positive mixture parameter the feasible set contains the positive law \((1-t)P+tU\), and the maximizing law is positive by moving toward it from any vanishing atom. Stationarity against changes having every marginal zero makes the log density a sum of three one-role functions. Limit along a subsequence as \(t\downarrow0\). Continuity of entropy and comparison with perturbations of each feasible law show \(S_*\) is a maximizer in the product closure. The same segment argument toward \(P\) in the original feasible set shows \(S_*>0\) on \(\operatorname{supp}P\).

The log-density on the support of \(S_*\) is a sum of the three role functions, since its restrictions there are a convergent sequence in a finite-dimensional subspace. Equal marginals now imply \(D(P\|S_*)=H(S_*)-H(P)\). The estimate (1) forces a genuine same-marginal law outside the corner-free support, with an explicit entropy gain for every admissible group.

The entropy increment concerns a law with the exact marginals. Its exponential scale is below the interpolated optimizer's \(O(1+\log(1/\delta))\) allowance for \(D(P\|S)\).
