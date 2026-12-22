# An entropy-bounded spectral localization tree

Let \(G=\mathbb F_2^d\), let \(U\) be the uniform additive law, and let \(S\) be any product-closure law with \(D(S\|U)\le J\). Suppose its first two original marginal densities are at most \(1+\epsilon\). Given \(0<\kappa<1/2\) and integer \(K\ge1\), there is a finite tree of compatible product cuts such that the leaves stopped before depth \(K\) have third spectral gap at least \(\kappa\) inside their own ambient subgroup, and their union has \(S\)-mass at least

\[
 1-K\kappa/2-\frac{J+\log 2}{K\log 2}.
\tag{1}
\]

Their \(X\)-cosets are disjoint even when their underlying subspaces vary. The same holds on the second role. Each leaf retains a genuine product-closure law after conditioning.

Starting at the whole group, if the conditional sum law has a character of absolute expectation greater than \(1-\kappa\), select its favored half-coset, which has conditional mass at least \(1-\kappa/2\). Split into the two matched first/second half-coset pairs, discarding points in the unfavored sum half. In a compatible parent cell the favored sum condition is exactly the union of the two matched rectangles. Each child has the same ambient subspace in all three roles, of codimension one relative to its parent. A path stops when no such character exists, or at depth \(K\). Stop also on a singleton. The local discard summed over any one level is at most \(\kappa/2\). The union of depth-\(K\) rectangles has uniform measure at most \(2^K4^{-K}=2^{-K}\). The event lower bound for relative entropy bounds its \(S\)-mass by \((J+\log2)/(K\log2)\), proving (1).

Write \(\lambda_i=S(B_i)\) and \(p_i=2^{-\mathrm{depth}(i)}\) for a stopped leaf. Its first two conditional marginal densities are pointwise at most \((1+\epsilon)p_i/\lambda_i\) relative to their own cosets. The \(S\)-mass of stopped leaves with \(\lambda_i<(1-\eta)p_i\) is at most
\[
 \frac{\epsilon+K\kappa/2+(J+\log2)/(K\log2)}{\eta}
\tag{2}
\]
for \(0<\eta<1\). Indeed the stopped first-role cosets are disjoint, so the sum of their nonnegative deficits \((1+\epsilon)p_i-\lambda_i\) is at most \(1+\epsilon\) minus their total mass. Every low-ratio stopped leaf has deficit at least \(\eta p_i\ge\eta\lambda_i\).

For a matched tilt \(M\) of a global factor optimum, every product cut \(B\) satisfies \(M(B)\le S(B)^{1-\theta}\). The discarded set at each internal node is a product cut because it restricts the third coordinate in that node to the opposite half. Each depth-\(K\) cell is another product cut. Thus for the union of all these rejected pieces, if their total \(S\)-mass is \(u\), the upper bound on their \(M\)-mass from summing product tests is \(2^{(K+1)\theta}u^{1-\theta}\). The result uses only a family of disjoint product cuts and the concavity of the power.

The tree provides compatible gap localization on most of the optimizer mass at an entropy cost independent of ambient rank. It does not by itself give small enough first-two defects relative to the acquired gaps. The simple upper defect estimate contains the cumulative leakage scale \(K\kappa\), whereas the available repair requires a defect much smaller than a positive power of \(\kappa\). The naive tilt estimate can also amplify discarded mass exponentially when \(K\) is of order \(a/\theta\). These are distinct precision and matched-mass obligations. [Original one-marginal conditioning](SpectralLocalization.md) · [Same-law expansion repair](../bridge_flat/SpectralGapRepair.md)

## Matched tilt mass via a random split of leaf labels

The counting factor in the preceding bound can be removed. Label the full leaf partitions of both first and second roles by matched labels, including the depth-limit leaves and placeholders for zero-mass cells. For a matched node, its children label the same favored half-sum relation, with second-role labels flipped when needed. Let \(D\) be the union of rectangles with the same label on both axes. Leaving \(D\) is exactly the first divergent split, so \(S(D^c)\le K\kappa/2\).

Independently color the common labels with two equally likely signs. The rectangle of plus on the first role and minus on the second role contains each point of \(D^c\) with probability \(1/4\) and contains none of \(D\). Averaging its product cut inequality and using concavity gives
\[
 \tfrac14 M(D^c)\le\bigl(\tfrac14 S(D^c)\bigr)^{1-\theta}.
\]
The union of matched depth-limit cells lies in the first-role union of their cosets. Its common first marginal mass is at most \(S(D^c)+S(\text{matched depth-limit cells})\). Thus the original tilt loses at most
\[
 4^\theta(K\kappa/2)^{1-\theta}+K\kappa/2+(J+\log2)/(K\log2)
\]
outside the stopped matched cells. The same first-role estimate gives the original tilt's mass of low-ratio matched leaves, bounded by their \(S\)-mass plus \(S(D^c)\). When upper repair within a leaf trims only first-role and second-role vertices, their global matched marginals suffice to charge the trim separately, because the respective leaf cosets are disjoint. This lets the product cuts be used without conditioning the tilt to have the leaf optimizer's marginals.

The random-label argument was found by the [native reviewer](../../reviews/bridge_second_review.md). It resolves the exponential loss in counting the cut pieces. The remaining precision issue is that the available conditional upper defect is on the cumulative leakage scale, while repair needs a defect smaller than the obtained gap to a positive power.

The flatness-ratio discard in (2) can omit the depth-limit term. For a stopped leaf, decompose its deficit as
\[
 (1+\epsilon)p_i-\lambda_i
 =[(1+\epsilon)p_i-S_X(X_i)]+S(\{X\in X_i\}\cap D^c).
\]
The first brackets are nonnegative and sum over stopped leaves to at most \(\epsilon\), as their first-role cosets are disjoint and extend to a full partition. The second terms sum to at most \(K\kappa/2\). Consequently the stopped low-ratio leaves have total \(S\)-mass at most \((\epsilon+K\kappa/2)/\eta\).
