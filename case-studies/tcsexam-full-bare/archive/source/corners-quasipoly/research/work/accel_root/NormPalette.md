# A norm-graph palette with exponentially small Fourier and return radius

Let \(K=\mathbb F_{2^m}\), \(L=\mathbb F_{2^{2m}}\) with \(K\subset L\), and \(q(x)=x^{2^m+1}\in K\). Work in the additive group \(V=L\oplus K\), of order \(n=2^{3m}\). Define \(C=\{(x,q(x)):x\in L\}\), of density \(\beta=2^{-m}\).

The polar form \(B(x,d)=x^{2^m}d+x d^{2^m}\) takes values in \(K\), and \(q(x+d)=q(x)+q(d)+B(x,d)\). For \(s=(x,q(x))\in C\), set \(H_s=\{(d,B(x,d)):d\in L\}\). This is an additive subspace of size \(2^{2m}\), and \((s+H_s)\cap C=\{s\}\) because \(q(d)=0\) only when \(d=0\).

Independently for each \(s\), choose a uniform random translate \(X_s\) of \(H_s\), and set \(A=\{(u,s+u):s\in C,\ u\in X_s\}\). A corner with arms of color \(s\) and nonzero step \(d\) requires that the two arms' first coordinates differ by \(d\in H_s\). Its base has color \(s+d\notin C\), a contradiction. This proves corner-freeness for every choice of translates. The color transition restricted to \(C\) is diagonal with \(\lambda=2^{-2m}\). Each row or column degree is binomial of mean \(2^m\), since each color contributes independently with probability \(\alpha=2^{-m}\). The probability any row or column degree lies outside \((1\pm1/m)2^m\) is at most \(4n\exp(-2^m/(3m^2))<1\) for large \(m\), so balanced translates exist.

For the Fourier bound, write characters as \(\chi_1(x)\chi_2(z)\) on \(L\oplus K\). With \(\mu_C=1_C/\beta\), we have
\[
 \widehat{\mu_C}(\chi_1,\chi_2)=\mathbf E_{x\in L}\chi_1(x)\chi_2(q(x)).
\]
For trivial \(\chi_2\) and nontrivial \(\chi_1\) this is zero. For nontrivial \(\chi_2\), square the sum and substitute the second summation variable \(x+d\). This gives
\[
 |\widehat{\mu_C}(\chi_1,\chi_2)|^2
 =\mathbf E_d\chi_1(d)\chi_2(q(d))\,\mathbf E_x\chi_2(B(x,d)).
\]
For \(d\ne0\), \(B(dt,d)=q(d)(t+t^{2^m})\) is surjective onto \(K\) as \(t\) ranges over \(L\), since the trace map has kernel \(K\). The inner sum vanishes for these \(d\). The \(d=0\) term is one, giving \(|\widehat{\mu_C}|=2^{-m}\).

In this corner-free example \(\alpha=\beta\), the full deficit is \(a=2m\log 2\), and both \(\lambda/\beta\) and the maximal nontrivial normalized Fourier coefficient equal \(\exp(-a/2)\). On any coset of codimension \(j\), the relative palette density differs from one by at most \((2^j-1)2^{-m}\). The rank is proportional to the deficit. As with [the bent-layer palette](BentPalette.md), taking a product with the full grid on an arbitrarily large binary space preserves the deficit, degree balance, the norm of nontrivial coefficients, and the radius. It introduces corners confined to the adjoining directions. The absolute Fourier threshold \(\alpha\beta/2\) in [StationaryTrades.md](StationaryTrades.md) cannot be replaced by a relative threshold that is much larger than \(\alpha\) using only balance, color density, or unqualified corner-freeness.

Under a product with a hypothetical high-rank, low-deficit \(A_0\), this construction gives a genuine corner-free example with the same radius degradation as the older Hamming gadget. The palette tensor Fourier coefficients on frequencies supported solely on the original factor are unchanged. Thus the product does not establish that a weak-Fourier premise also fails on high-rank, low-deficit corner-free inputs.
