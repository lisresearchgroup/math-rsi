# Pair-witness completion and an exact corner-free obstruction

For a corner-free set \(A\subseteq G^2\), let \(W_A(v)\) count the ordered nonzero corners that contain \(v\) and whose two other points belong to \(A\). The set
\[
 {\rm Safe}(A)=\{v:W_A(v)=0\}
\]
contains \(A\), and exactly records points that can each be adjoined individually. Its behavior under independent thinning can be quantified from a witness-degree estimate.

## Stability for points with enough witnesses

Fix \(v\). Form a simple graph on the two other points of each nonzero corner containing \(v\). For any prescribed second point \(w\ne v\), an ordered assignment of \(v,w\) to two distinct roles determines at most one corner. Two points determine the step once their roles are known: the difference of first coordinates is either zero or \(\pm d\), and if zero, the difference of second coordinates is \(\pm d\). Thus \(w\) appears in at most six ordered witnesses, and each simple edge accounts for at most six witnesses. The graph has degree at most six, and greedy edge selection extracts a matching of at least \(W_A(v)/66\) edges: a chosen edge removes at most eleven edges. Under independent retention with probability \(\rho\), all endpoints of each matched edge survive with probability \(\rho^2\), independently between edges. Consequently
\[
 \Pr(v\in {\rm Safe}(A_{\rm thin}))
 \le \exp(-\rho^2 W_A(v)/66).
\]
A union bound over all \(n^2\) points recovers exclusion of every point with \(W_A(v)\ge 300\rho^{-2}\log n\) with probability at least \(1-n^{-2}\) for \(n\ge2\). All original points of \(A\), including deleted ones, belong to the permissive enclosure of the thinning. This is genuine noise stability for points with many witnesses.

## Failure of a universal useful enclosure on actual corner-free inputs

Take an arbitrary corner-free \(B\subset H^2\), and let \(K\) have odd order \(m\). In \((H\times K)^2\) use
\[
 A=B\times D,\qquad D=\{(u,u):u\in K\}.
\]
The product is corner-free: a nonzero corner step would have a nonzero component in \(H\) or in \(K\), and both \(B\) and \(D\) are corner-free. The three role maps on \(D\), given by \(x,y,x+y\), are bijections since doubling on \(K\) is invertible.

If two vertices of a possible corner belong to \(A\), their \(K\)-pairs agree. Indeed, any two roles of the three corner vertices agree on one of their \(x,y,x+y\) coordinates, which determines the \(D\)-pair. As they occupy distinct roles, equality of their pairs forces the step in \(K\) to be zero. The third vertex is therefore on the same diagonal layer. Conversely, on a diagonal layer every witness for a point is exactly a witness in \(B\). Under the identification \((H\times K)^2=H^2\times K^2\) one obtains
\[
 {\rm Safe}(A)=({\rm Safe}(B)\times D)\ \cup\ (H^2\times(K^2\setminus D)).
\]
The enclosure density is at least \(1-1/m\), while the actual input density is \(\delta_B/m\). One may take \(B\) from the [carry-free norm construction](../structure/AMBIENT_OBSTRUCTION.md) with \(N=|H|\), \(\delta_B\ge e^{-C\sqrt{\log N}}\), and choose odd \(m\) of order \(e^{\sqrt{\log N}}\). The obstruction then applies to actual corner-free inputs of density at least \(e^{-C'\sqrt{\log|H\times K|}}\), even though the added coordinate has exactly uniform marginals in all three roles. Thus a universal small or nearly occupied enclosure cannot be obtained by individual pair-witness exclusion alone, even before thinning. A selector may still use compatible joint choices or additional arithmetic conditions.

## Constant-proportion thinning can erase every witness at many blocked points

Use instead \(K=\mathbb F_2^r\) with \(m=2^r\), and again let \(A=B\times D\). For any fixed \(b\in B\) and distinct \(u,v\in K\), the point \((b,(u,v))\notin A\) has exactly one witness. Indeed, if both other points belong to \(A\), all three \(H\)-components belong to \(B\), so the \(H\) step is zero. In the \(K\)-component, two diagonal points with distinct roles can share neither their first nor their second coordinate unless the step is zero. The only possible roles of the two diagonal points are therefore the two arms, and their pairs must be \((u,u)\) and \((v,v)\) at step \(u+v\).

Under independent \(\rho\)-thinning, write \(R_b\subseteq K\) for the retained diagonal tags attached to \(b\). The blocked off-diagonal tags at this \(b\) are exactly the \(|R_b|(|R_b|-1)\) distinct ordered pairs from \(R_b\). All other tags at this \(b\) are safe, including the off-diagonal tags whose unique witness was erased. The normalized expected mass of these newly safe off-diagonal points over \(b\in B\) is
\[
 (1-\rho^2)(1-1/m)\delta_B.
\]
For fixed \(0<\rho<1\) and \(|B|\to\infty\), this mass is at least half its expectation with probability tending to one. Indeed, the contribution to the mass divided by \(\delta_B\) is the average of \(|B|\) independent random values in \([0,1]\), one per \(b\). The thinned set has density \((1+o(1))\rho\delta_B/m\) with probability tending to one by its binomial size. Applied with \(m\) of order \(\exp(\sqrt{\log|H|})\) and the same choice of \(B\), this gives dense-on-the-logarithmic-scale exact corner-free inputs. The witness loss creates bogus safe mass larger than the entire original \(A\) by a factor of order \(m\). In the special case \(|H|=1\), the unthinned binary diagonal is already maximal corner-free and still has exactly one witness for every outside point.

Pinned Lean geometry (`DiagonalWitness.lean`) uses the actual Task.Basic predicate. It proves that the diagonal-tag product is corner-free, its cardinality is multiplied by \(|K|\), the tag step vanishes when two vertices are on an odd-order diagonal, and the two binary-tag arms have the unique stated step. The direct axiom audit (`diagonal-audit-2.log`) lists only subsets of the three permitted axioms. The quantitative noise estimates and scaled hull counterexamples are mathematical derivations.
