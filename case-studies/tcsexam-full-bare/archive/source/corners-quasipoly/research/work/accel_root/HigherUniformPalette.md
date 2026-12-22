# The small-radius obstruction can have any fixed-order Gowers uniformity

Fix an integer \(s\ge2\), and choose an integer \(r\ge\max(s,2)\). Let \(K=\mathbb F_{2^m}\), let \(L=\mathbb F_{2^{rm}}\), put \(Q=2^m\), and fix any nontrivial additive character \(\psi\) of \(K\). Use the sign \(f(x)=\psi(N(x))\) on \(L\), where \(N(x)=\prod_{i=0}^{r-1}x^{Q^i}\) is the norm to \(K\). In particular \(f(0)=1\).

For \(h_1,\ldots,h_r\in L\), the additive derivative of order \(r\) of \(N(x)\) is independent of \(x\) and equals
\[
 B(h_1,\ldots,h_r)=\det(h_i^{Q^j})_{1\le i\le r,\,0\le j<r}.
\]
Every monomial missing a direction cancels. The remaining monomials are the permanent of the displayed matrix, and permanent equals determinant in characteristic two. The determinant takes values in \(K\) since it is a derivative of the norm. It vanishes precisely when the inputs are \(K\)-linearly dependent. One direction follows by linearity in the rows over \(K\). For the other, singularity on a basis would give a nonzero linearized polynomial \(\sum_{j<r}c_j X^{Q^j}\) vanishing on the basis and hence on \(L\), which is impossible by its degree bound. For independent \(h_1,\ldots,h_{r-1}\), the map in the last input is a surjective \(K\)-linear map to \(K\). For dependent first inputs it is zero. Averaging the character of the derivative therefore gives
\[
 \|f\|_{U^r(L)}^{2^r}
 =\Pr(h_1,\ldots,h_{r-1}\text{ are dependent over }K)
 \le \sum_{j=0}^{r-2} Q^{j-r}\le 2Q^{-2}.
\]
By monotonicity, \(\|f\|_{U^s(L)}\le (2Q^{-2})^{1/2^r}=:\varepsilon\).

Take a large even \(k\) and \(m=2^{r+2}k\). In \(V=L^k\), let \(C\) be the colors with exactly \(k/2\) coordinates of sign \(-1\). The bias \(|\mathbf E f|\le\varepsilon\) gives \(\beta=|C|/|V|\ge1/(2(k+1))\) for large \(k\) by the binomial formula. Let \(F\) be the middle-layer Boolean indicator on \(\{\pm1\}^k\), and expand it in the Walsh monomials with coefficients \(c_I\), bounded by one in modulus. For nonempty \(I\), the function \(g_I(x)=\prod_{i\in I}f(x_i)\) has \(U^s(V)\) norm at most \(\varepsilon\) by product factorization, and \(|\mathbf E g_I|\le\varepsilon\). Subtracting the actual mean gives
\[
 \|1_C/\beta-1\|_{U^s(V)}
 \le \beta^{-1}\sum_{I\ne\varnothing}|c_I|\|g_I-\mathbf E g_I\|_{U^s(V)}
 \le 2^{k+1}\varepsilon/\beta.
\]
This is exponentially small in \(k\) at the prescribed \(m\). The argument uses one high-degree sign per block.

For \(u\in C\), take \(H_u\) to be the span of the vectors equal to \(u_i\) in one negative-sign block \(i\) and zero in the other blocks. Adding any nonzero element of \(H_u\) to \(u\) turns at least one negative sign into \(f(0)=1\) and leaves all positive-sign blocks fixed. Thus \((u+H_u)\cap C=\{u\}\). As in the [bent-layer example](BentPalette.md), use independent uniform affine translates \(X_u\) of \(H_u\) as the first-coordinate fibers of the corner-free set. The colors all have fiber size \(2^{k/2}\). Balanced translates exist since the mean row and column degree \(\beta 2^{k/2}\) grows exponentially in \(k\), whereas \(\log |V|=rmk\log 2\) is quadratic in \(k\). The color return spectral radius is \(2^{-k/2}\). The density deficit \(a=-\log(\beta 2^{k/2}/|V|)\) is \(\Theta_r(k^2)\).

For every fixed \(s\), the relative radius and centered normalized \(U^s\) norm are both \(\exp(-\Omega_s(\sqrt a))\) along balanced corner-free examples. Their rank is linear in \(a\). Taking a product with the full grid on a binary space \(W\) leaves the deficit, degree balance, return radius and Gowers norm unchanged in the stated normalizations. The free directions introduce corners. The statement rules out a fixed-order palette Gowers large-norm inverse at inverse-polynomial scale based on density and balance, or with corner-freeness but without a high-rank size condition.
