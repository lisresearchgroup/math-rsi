# Conditional fiber-norm optimization and its compatible split cost

Let \(G=\mathbb F_2^d\), \(N=|G|\), and \(U_z\) uniform on the fiber \(x+y=z\). Choose positive weights in two roles and form the fiber densities
\[
 f_z(x,y)=\frac{a_X(x)a_Y(y)}{\mathbb E_{U_z}a_Xa_Y},\qquad
 F_z=\mathbb E_{U_z}1_A f_z^{1-\theta},\qquad
 F_p=(\mathbb E_z F_z^p)^{1/p},
\]
for \(0<\theta<1/2\) and \(p>1\). Optimize over the closure of the families of fiber densities. This is compact in the finite product of probability simplices. Uniform factors give \(F_p\ge\delta\).

Let \(\nu(z)=F_z^p/F_p^p\) be a density on the uniform sum role. Take \(S\) with sum density \(\nu\) and conditional fiber densities \(f_z\), and \(M\) with that sum density and conditional laws proportional to \(1_A f_z^{1-\theta}\). The law \(S\) is in the product-factor closure. For approximating positive first and second factors, multiply the third factors by \(\nu(z)/\mathbb E_{U_z}a_Xa_Y\) to obtain the specified sum law. The same convergence proof works at zero \(\nu\). At a maximizer \(S\) and \(M\) have exact common marginals. A positive one-role deformation \(a_X\mapsto a_X e^{th}\) preserves the fiber-family closure and the derivative of \(\log F_p\) is \((1-\theta)(\mathbb E_Mh-\mathbb E_Sh)\). The same holds for \(Y\), and equality in \(Z\) is by construction. The omitted marginal satisfies \(\nu(z)\le F_p^{-p}\le e^{pL}\) for \(L=\log(1/\delta)\). The \(\nu\)-mass on \(F_z<F_p/2\) is at most \(2^{-p}\). On the other fibers conditional Hölder gives \(\|dM^z/dS^z\|_{1/\theta}\le2/F_p\), by direct cancellation of powers. Thus after that initial removal a relative likelihood cap \(K=\exp(O(1+L))\) discards only a small constant more mass.

## Conditional positive comparison

For every nonnegative \(h\) on \(X\), testing the multiplier \(h^{1/(1-\theta)}\) gives exactly
\[
 \mathbb E_{z\sim\nu}
 \left(\frac{\mathbb E_{M^z}h}{(\mathbb E_{S^z}h^{1/(1-\theta)})^{1-\theta}}\right)^p\le1 .
 \tag{1}
\]
The quotient is defined as zero if its denominator is zero, which forces a zero numerator. Approximate zero multipliers by positive ones in each fiber to justify this claim, or retain the limiting conditional score as nonnegative on fibers with zero denominator and keep only the displayed lower bound on the limiting objective. In particular (1) is valid for every different choice of \(h=h_{x'}\) in the adaptive self-codegree transfer. An analogous inequality holds for the Y role.

Here is how (1) could replace the usual two-sided cut comparison if the same upper rectangle control were acquired for \(S\). Suppose the retained tilt \(a_{XZ}\) is dominated by \(K s_{XZ}\) and has a large independent self-codegree witness of probability \(w_*\). Take its usual adaptive probability density \(\rho(x')\) and \(h_{x'}(x)\), with \(\rho,h_{x'}\le R=4/w_*\) and \(h_{x'}\) of mean one. Set \(t(x',z)=\mathbb E_x a(x,z)h_{x'}(x)\le R\) and \(q_{x'}(z)=\mathbb E_{S^z}h_{x'}^{1/(1-\theta)}\). The upper relative cut estimate for \(s\) down to product depth \(\zeta\) implies, by layer cake and the exact marginal integrals, that for each \(x'\) and each \(V\subset Z\),
\[
 \int_V q_{x'}(z)\,d\nu(z)
 \le (1+\beta)R^{\theta/(1-\theta)}\nu(V)
       + R^{1/(1-\theta)}\sqrt{\zeta}.
\]
If \(\theta\log R\) and \(\beta\) are small constants, the \(q_{x'}>1+c\) event has mass at most \(O(R^{1/(1-\theta)}\sqrt{\zeta})\), with \(c>0\) a suitably chosen small constant. By (1) and \(t\le\mathbb E_{M^z}h\), this gives \(\mathbb E_{\rho\otimes\nu} t^p\le(1+c)^p+O(R^{p+1/(1-\theta)}\sqrt{\zeta})\). The adaptive positive transfer under \(s\), using the absolute cap of \(a\), now applies at \(j=p\). Indeed take \(\zeta\) sufficiently small to bound the additive errors, use the existing positive test with \(h_{x'}^p\)-tensor profiles, and obtain \(\mathbb E_{\rho\otimes S}t^p\le(1+2c)^p\). Since \(a\le Ks\), Hölder gives \(\mathbb E_{\rho\otimes a}t\le K^{1/p}(1+2c)\), contradicting the high self-codegree if \(p\) is a sufficiently large multiple of \(\log K\). This uses only one-role factor variations. It does not need the optimizer to admit an independently selected sum cut.

If product repair and upper tests were available, the cap \(pL=O((1+L)^2)\) with \(p=O(1+L)\) would start the first cross moment at order \(O((1+L)^2)\), making \(\log R=O((1+L)^3)\). The rank and relative norm scales can therefore fit \(\theta\asymp(1+L)^{-3}\) with small enough constant. The obstacle is acquisition of the weighted upper tests at this optimizer.

## Exact compatible coset split

Let \(H\le G\) have index \(K_0\). Fix an \(X\)-coset \(I\) and a sum coset \(J\), with the corresponding \(Y\)-coset \(J-I\). For \(z\in J\) write \(m_I(z)=M^z(X\in I)\), \(s_I(z)=S^z(X\in I)\). Restricting the factors and evaluating the new fiber functional yields
\[
 \left(\frac{F_{\mathrm{child}}}{F_p}\right)^p
 \ge K_0^{p\theta+1}\mathbb E_{z\sim\nu}
       1_J(z)\frac{m_I(z)^p}{s_I(z)^{p(1-\theta)}}.
 \tag{2}
\]
The size factor \(K_0^\theta\) in each fiber is the change of its ambient averaging size, and \(K_0\) in the outer average comes from the ambient sum size. For \(p\theta<1\), the sum of the conditional quotients can equal one when the conditional laws are both concentrated on one \(X\)-coset, even though their uniform value is \(K_0^{1-p\theta}\).

There is an actual corner-free example in which an upper sum-marginal coset gain has no improving compatible child. Put \(G_1=\mathbb F_2\times \mathbb F_2^3\times\mathbb F_2^3\). Use eight edges
\[
 x_u=(b(u),u,0),\quad y_u=(c(u),0,u),\quad
 z_u=(b(u)+c(u),u,u),\qquad u\in\mathbb F_2^3 .
\]
Choose the table of counts for \((b(u),b(u)+c(u))\) to be \(3,1,3,1\) in lexicographic order. Each first and second role value appears once, so the set is corner-free. Each occupied sum has one edge. The two masks consisting of the \(x_u\)'s and the \(y_u\)'s have a unique representation for each such sum, because its second and third blocks recover the indices. Their product factors force the conditional reference onto the chosen edge in every occupied sum. By conditional Hölder this is optimizing, with
\[
 F_p=N_1^{-\theta}(8/N_1)^{1/p},\qquad N_1=|G_1|.
\]
The shared sum marginal is uniform on the eight \(z_u\)'s. Its mass on first bit zero is \(3/4\). For the subgroup given by first bit zero, each compatible child of the original set has either three or one occupied sums and remains uniquely representable after translation. Its exact optimum ratio is
\[
 \frac{F_{\mathrm{child}}}{F_p}
 =2^\theta(2m/8)^{1/p},\qquad m\in\{3,1\}.
\]
Every such ratio is below one when \(p\theta<\log_2(4/3)\). This is a failure of compatible gain for this potential on a genuinely corner-free set.

The same obstruction persists under direct product with any other corner-free set \(A_0\). For a supported fixture sum \(z_1\), conditioning on the unique fixture pair in an arbitrary full conditional fiber law gives a factorized reference on its \(A_0\) fiber. Let \(s\) be the probability of that fixture pair under the full fiber law. The full fiber score equals \(N_1^{-\theta}s^{1-\theta}\) times the score in the \(A_0\) fiber. Its \(p\)-th power first averaged over \(z_0\) is at most \(N_1^{-p\theta}F_p(A_0)^p\). Average over fixture sums and use product factors for equality. The same argument holds for each fixture child, so both child ratios and the biased sum coset are unchanged. The product is corner-free because any nonzero step has a nonzero projection into at least one factor. Thus a large-rank hypothesis on a corner-free input, if available from a separate input, does not by itself correct the split law.

When \(p\theta\ge1\), jointly convex Jensen yields the expected single-role gain in either of the two inner roles. The homogeneous quotient \(m^p/s^{p(1-\theta)}\) is convex since \(p(1-\theta)\le p-1\). The same condition restores the sum-role gain by applying Jensen inside each fiber. In the present positive transfer the worst adaptive profile has \(\log R=O(p(1+L)^2)\), so using that regime doesn't give the needed small bound on \(\theta\log R\). This is the remaining parameter conflict for the fiber-norm attempt.
