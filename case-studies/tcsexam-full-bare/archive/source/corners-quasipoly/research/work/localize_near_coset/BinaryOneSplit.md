# Exact objective comparison for one binary split

Let \(U\) be uniform on \(x+y=z\) in a finite abelian group, and let \(\chi:G\to\mathbb F_2\) be a nontrivial homomorphism. Let \(S\) be a product-closure law, \(M\) its optimizer tilt on \(A\) of exponent \(1-\theta\), and let \(F\) be the objective. In particular, assume the actual three marginals of \(S\) and \(M\) coincide. Then they assign exactly the same masses to every one of the four cells \(\{\chi(X)=i,\chi(Y)=j\}\).

Indeed, for either law, the three probabilities of the bit values of \(X,Y,Z\), together with total mass, determine the quartet of cell masses. For example
\[
 \Pr(0,0)=\tfrac12\bigl(\Pr(\chi(X)=0)+\Pr(\chi(Y)=0)+\Pr(\chi(Z)=0)-1\bigr).
\]
The other formulas follow by subtracting from their row or column sums. This identity concerns one split before conditioning.

For a chosen cell \(B\) with \(S(B)>0\), view the conditioned \(S_B\) as a reference on the translated subgroup cell, with its own uniform law \(U_B\). Conditioning on \(B\) preserves the closure of product laws. Let \(F_B^\mathrm{test}\) be the weighted objective of this candidate for \(A\cap B\) relative to \(U_B\). The density transformation gives
\[
 F_B^\mathrm{test}
   = F\frac{M(B)}{S(B)^{1-\theta}U(B)^\theta}
   = F\left(\frac{S(B)}{U(B)}\right)^\theta .
\]
Thus if the favored sum half has mass at least \(1-\omega\), one compatible cell \(B\) has \(S(B)\ge(1-\omega)/2\). Since \(U(B)=1/4\), the actual local optimum is at least \(F(2(1-\omega))^\theta\).

This exact gain does not require that the local tilt of the candidate has the same internal marginals as the candidate. To repeat the argument at a new preferred split using this same identity, one can reoptimize in the selected cell, which restores identical optimizer and tilt marginals. Such reoptimization has no known mechanism preserving pointwise near-flatness of both first roles. Conversely, tracking the original optimizer through many compatible splits preserves a ceiling on the unconditional marginals but introduces cumulative leakage into the conditional cap, which can be larger than the needed power of the final spectral gap. The identity above does not assert mass equality for arbitrary many-character cells.

## Aggregate agreement on a matched rectangle partition

There is an approximate counterpart for an adaptive partition. Let \((L_j)_j,(R_j)_j\) be two partitions of the first and second roles by the same label set, and let \(D=\bigcup_j (L_j\times R_j)\) on the additive plane. Write \(\lambda_j=S(L_j\times R_j)\) and \(\mu_j=M(L_j\times R_j)\). From exact equality of the full first marginals,
\[
 \sum_j|\mu_j-\lambda_j|\le S(D^c)+M(D^c).
\tag{1}
\]
Indeed the difference in each matched cell is the opposite difference of leakage from its own X row class, and the off-matched parts of these row classes are disjoint.

The native independent review also supplied a global leakage comparison with no leaf-count factor. Give each label an independent fair sign. The product cut with positive first-role labels and negative second-role labels hits each off-matched atom with probability \(1/4\), and no matched atom. Global factor optimality gives \(M(T)\le S(T)^{1-\theta}\) for each such cut \(T\), by testing the conditioned reference. Averaging and applying Jensen yields \(M(D^c)\le4^\theta S(D^c)^{1-\theta}\). One may add fresh role-specific dummy labels for unmatched classes.

Thus outer matched cells with \(\mu_j<(1-c)\lambda_j\) have total S-mass at most \((S(D^c)+M(D^c))/c\). In every other cell the same conditioning calculation as above gives
\[
 F_j^\mathrm{test}\ge(1-c)F\left(\frac{\lambda_j}{U(L_j\times R_j)}\right)^\theta.
\]
For matched affine cells that carry most of their X-class mass, the last factor is a gain proportional to the depth of the cell, with the missing off-cell mass affecting only \(c\). This resolves one objective comparison, while the needed conditional marginal defect versus internal gap remains a separate issue.
