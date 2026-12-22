# Weighted cyclic codegrees by modeling the log-factor labels

Let \(G=\mathbb Z/n\mathbb Z\), let \(S\) be a positive product law on its additive plane with density \(f\) relative to uniform \(U\), and let \(M\) be any base law satisfying \(D(M\|U),D(M\|S)\le J\). Write \(\mu_i\) for the marginals of \(M\) and assume \(S_i\ll\mu_i\). There is an absolute \(C\) such that if \(\log n\ge C(1+J)^{12}\), then on a set of \(M\)-mass at least \(9/10\),
\[
 \sum_{z'}\frac{S(x,z'-x)S(z'-y,y)}
                 {\mu_X(x)\mu_Y(y)\mu_Z(z')}
 \ge \exp[-C(1+J)^{12}].
\tag{1}
\]
Terms with zero numerator are omitted. Unlike the [prime-field rank argument](../poly_resume/ReferenceCodegreeLower.md), the cyclic method uses a slack in the score on the arms.

## Moderate bases and integer score labels

Fix a small absolute failure allowance, for example \(1/100\) for each of the following tail tests. Choose \(B=C_0(1+J)\). Outside that allowance in \(M\)-mass per test one has
\[
 e^{-B}\le f(x,y)\le e^B,\qquad M(x,y)\le e^B/n^2.
\]
For the upper score bound use \(U\{f>e^B\}\le e^{-B}\) and \(D(M\|U)\). For the lower score bound use \(S\{f<e^{-B}\}\le e^{-B}\) and \(D(M\|S)\). The upper atom bound follows from \(D(M\|U)\) in the same way. Thus any event of \(M\)-mass at least \(1/20\) contains at least \(n^2e^{-O(B)}\) bases satisfying all three bounds.

Partition the two integer representative circles into 16 consecutive intervals each and keep a box holding at least a fixed fraction of those bases. Each first and second coordinate then has a fixed integer representative in an interval of length at most \(\lceil n/16\rceil\). Their integer sums run through an interval shorter than \(n\), giving unique integer representatives of the relevant third roles. Write \(\log f(x,y)=h_X(x)+h_Y(y)+h_Z(x+y)\), and set
\[
 \alpha(x)=\lfloor h_X(x)/B\rfloor,\quad
 \beta(y)=\lfloor h_Y(y)/B\rfloor,\quad
 \gamma(z)=\lfloor-h_Z(z)/B\rfloor .
\]
On moderate bases \(\alpha(x)+\beta(y)-\gamma(x+y)\) lies in the set \(-2,-1,0,1\), because the rounded remainder lies in \((-1,2)\). Choose one value \(j\) keeping a constant fraction. For an integer \(N>4n\), map the three role representatives to
\[
 \tilde x=x+N\alpha(x),\quad
 \tilde y=y+N\beta(y),\quad
 \tilde z=z+N(\gamma(z)+j).
\]
There is at most one lift per role vertex. The chosen bases give a graph between sets \(X,Y\) of lifted roles whose edge sums all lie in the lifted set \(Z\). Its edge count is at least \(n^2e^{-O(B)}\), with all role sizes at most \(n\). On any compatible lifted triple from those masks, comparison modulo \(N\) and the small original intervals recover the correct original sum, and the label equation gives \(f(x,y)\ge e^{-6B}\).

## Additive extraction and bounded-cardinality model

Use the [length-three graph extraction](../critical_cap/CompatibleRoleCap.md) on this lifted graph in \(\mathbb Z\), replacing the sum of the three edge labels along a length-three path by their alternating sum. The proof keeps \(n^2e^{-O(B)}\) edges on \(X'\times Y'\), with \(|X'|,|Y'|\ge ne^{-O(B)}\) and \(|X'+Y'|\le ne^{O(B)}\). Let \(D=X'\cup Y'\) and \(Z'=Z\cap(X'+Y')\), so \(Z'\subseteq2D\). Fixed-order sumsets such as \(12D-12D\) have cardinality at most \(ne^{O(B)}\). Indeed the cross sum bound and minimum-expansion Plünnecke with base \(Y'\) give \(|2X'|\le K^2|Y'|\) for \(K=|X'+Y'|/|Y'|\), and the other self sum is symmetric. Thus \(D+D\) has size at most \(e^{O(B)}|D|\), and the fixed-order difference bounds follow by the same minimum-expansion proof and the Ruzsa triangle inequality.

Choose an odd target modulus \(q\) of size \(O(|12D-12D|)\) with a sufficiently large absolute factor. In particular \(ne^{-O(B)}\le q\le ne^{O(B)}\). Choose a prime \(P\) much larger than \(q\) and all absolute values in \(12D-12D\). For a nonzero multiplier \(\lambda\) modulo \(P\), write \([\lambda u]_P\) for the integer representative in \([0,P-1]\). A random such multiplier has the following property with positive probability:
\[
 q\nmid [\lambda u]_P+kP
 \quad (u\in(12D-12D)\setminus\{0\},\ |k|\le16).
\tag{2}
\]
For fixed nonzero \(u\) and \(k\), the representative is uniform in \(\{1,\ldots,P-1\}\), so the failure probability is at most \(1/q+1/(P-1)\). The union bound proves the property. No bound on the integer heights or the auxiliary prime \(P\) enters \(q\).

Put \(\phi(u)=[\lambda u]_P\bmod q\). Among the retained edges \(\tilde x+\tilde y=\tilde z\), one value \(j_0\in\{0,1\}\) of the carry
\([\lambda\tilde x]_P+[\lambda\tilde y]_P-[\lambda\tilde z]_P=j_0P\)
keeps at least half. Place the first two masks at \(\phi(X'),\phi(Y')\), and the third at \(\phi(Z')+j_0P\). Property (2) preserves injectivity on each mask and forces every additive triple in the modeled hull to come from an exact lifted integer triple. In fact its model equality would otherwise give \([\lambda u]_P+kP\equiv0\bmod q\) with nonzero integer error \(u=\tilde x+\tilde y-\tilde z\), and \(|k|\le16\). Similarly equality of a difference of two first-role coordinates and a difference of two second-role coordinates lifts to exact equality of those integer differences. All tested errors lie in \(2D-2D\). A third-role difference is the difference of two sums of two elements of \(D\), and \(\tilde x+\tilde y-\tilde z\) has that same form. First- or second-role differences are padded by one fixed element on each side. Step reflection tests \(\tilde x_1+\tilde y_0-\tilde x_0-\tilde y_1\). Padding equal terms puts every error in \(12D-12D\). This also forces corresponding differences of original representatives to agree as integers, by reduction modulo \(N\) and the short coordinate intervals. A nonzero modeled corner therefore lifts to a genuine original corner.

## Crossing from the selected bases

The selected edges in the model form a set of density \(\ge e^{-O(B)}\) in \((\mathbb Z/q\mathbb Z)^2\). The [diagonal progression count](../next_cyclic/HullHoles.md) applied to that set gives at least \(q^3\exp[-O((1+B)^{12})]\) nontrivial diagonal progressions, under the ambient size gate. Its crossing argument puts the two arms at step twice the progression step inside the modeled arithmetic hull. Their base is the earliest endpoint and lies among the original chosen bases. Each base and prescribed nonzero step has at most two representations by this construction, since doubling on a cyclic group has fibers of size at most two. Each modeled crossing lifts injectively to original bases and steps: the original vertices determine their unique role labels, and (2) forces equality of step representatives. Both original arms have density at least \(e^{-6B}\) under \(S\).

If all original bases in the initial event had fewer than \(n\exp[-C_1(1+J)^{12}]\) such steps, the lifted count would contradict this, since \(q\ge ne^{-O(B)}\). We conclude that outside an event of \(M\)-mass less than \(1/20\), there are this many steps for which the product of the two reference arm atom masses is at least \(n^{-4}e^{-12B}\). Intersect also with first- and second-role atoms of \(\mu_i\) at most \(e^B/n\); the two discarded role masses are small by data processing and the uniform upper-tail estimate. Sum over the resulting distinct third roles. Their inverse \(\mu_Z\)-mass sum is at least the square of their number by Cauchy–Schwarz, as in the finite-field codegree argument. This proves (1).

A corner-free tilted law instead has only the designated additive common neighbor. This supplies the cyclic lower reference overlap at a uniform logarithmic cost. A relative overlap-to-gain theorem at this small scale remains open.

[Independent mathematical review](../../reviews/score_model_review.md) · [Odd-order extension](OddWeightedCodegree.md)
