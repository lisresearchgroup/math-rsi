# Balanced binary palettes with weak Fourier coefficients and small return radius

Let \(k\) be a large even integer, set \(\ell=k\), and put \(V=(\mathbb F_2^\ell\times\mathbb F_2^\ell)^k\). On a block write \(q(u,v)=u\cdot v\). Let \(C\subset V\) consist of colors \(s\) for which precisely \(k/2\) of the blocks have \(q(s_i)=1\). Write \(r_0=k/2\), \(n=|V|\), and \(\beta=|C|/n\).

The bias of a block is \(2^{-\ell}\), and for every block character \((a,b)\),
\[
 \mathbf E_{u,v}(-1)^{u\cdot v+a\cdot u+b\cdot v}=2^{-\ell}(-1)^{a\cdot b}.
\]
Summing in \(v\) restricts \(u\) to \(b\). Thus \(\beta={k\choose r_0}2^{-k}(1-2^{-2\ell})^{r_0}\ge 1/(2(k+1))\). For any nontrivial character of \(V\), condition on all blocks except one where the character is nontrivial. Membership in \(C\) either excludes all values of that block or prescribes one quadratic bit. The magnitude of the conditional Fourier coefficient is at most \(2^{-\ell-1}\), by that formula and the zero mean of the nontrivial character. Hence
\[
 \max_{\chi\ne 1}|\widehat{1_C/\beta}(\chi)|\le (k+1)2^{-\ell}.
\]
By character orthogonality, the relative palette density in any affine coset of codimension \(j\) differs from one by at most \((2^j-1)(k+1)2^{-\ell}\).

For each \(s\in C\) and each active block \(i\) with \(q(s_i)=1\), take the vector \(d_{s,i}\) supported in block \(i\), with block value \(s_i\). Let \(L_s\) be the span of these \(r_0\) independent vectors. Every nonzero \(d\in L_s\) changes at least one active bit from 1 to 0 and leaves all inactive bits zero. Thus \((s+L_s)\cap C=\{s\}\).

Independently for each \(s\), choose a uniform random translate \(X_s\) of \(L_s\), and take \(A=\{(x,s+x):s\in C,\ x\in X_s\}\). If a corner with nonzero shift \(d\) has arms of color \(s\), their first coordinates differ by \(d\in L_s\), but the base has color \(s+d\notin C\). This proves corner-freeness for every choice of translates.

For every fixed row \(x\), the degree is binomial of mean \(\beta 2^{r_0}\), because each color contributes independently with probability \(\alpha=2^{r_0}/n\). The same is true for each column. A Chernoff bound gives failure probability at most \(4n\exp(-\beta 2^{r_0}/(3k^2))\) for the event that some degree lies outside \((1\pm1/k)\beta 2^{r_0}\). This tends to zero since \(\log n=2k^2\log2\). There exist translates with all degrees in that range.

The color transition restricted to \(C\) is diagonal. Its diagonal is \(2^{-r_0}\), since an ordered same-color pair yields the original color exactly when its entries coincide. Consequently the spectral radius satisfies \(\lambda/\beta\le2(k+1)2^{-k/2}\). The logarithmic density deficit is \(a=-\log(\alpha\beta)=\Theta(k^2)\). Both \(\lambda/\beta\) and the largest nontrivial normalized palette Fourier coefficient are therefore \(\exp(-\Omega(\sqrt a))\).

For a high-rank relaxation, take \(A\times W^2\) in \((V\times W)^2\), for any binary vector space \(W\). The palette is \(C\times W\) and the fibers \(X_{(s,w)}=X_s\times W\) reuse the same translate across \(w\). The palette Fourier coefficients vanish at nonzero \(W\) frequency and otherwise agree with those above. Colors still cannot switch to a different \(V\)-value. On each \(W\)-block the restricted transition has constant row sum \(2^{-r_0}\), so the radius is unchanged. The deficit is unchanged and each degree is multiplied by \(|W|\). The product has corners with step in \(W\) when \(W\ne\{0\}\). The genuine corner-free gadget has rank linear in its deficit.

This rules out upgrading the Parseval contrapositive to an inverse-polynomial normalized Fourier coefficient using only density, balanced degrees and a small radius. It also rules out that upgrade for corner-free inputs without a rank-to-deficit size gate. It leaves open an inverse argument using a compatible localized cut, or strengthening the premises with genuinely high-rank corner-freeness.
