# A coordinate-free window cover and the balanced-box normalizer

Let \(\Omega\) be any finite set of actual additive triples in \(G\), with \(x+y=z\), considered as a uniform ambient domain. Optimize the product-factor objective \(F\) of [Weighted Localization](../density/weighted-localization.md) on \(\Omega\). Its reference and tilt \(S,M\) share all marginals. Fix any two distinct roles \(i,j\), a window \(D\) in role \(i\) of nonzero common mass \(t\), and a nonempty set \(C\subset G\). For every \(a\in \pi_j(\Omega)-C\), let the child ambient domain be the complete rectangle \(D\times(a+C)\) in the \((i,j)\) chart, regarded in original coordinates. Extend all conditioned weights by zero outside \(\Omega\cap\{i\in D,j\in a+C\}\), and restrict the corner-free input to that intersection. Some child satisfies
\[
\frac{F_{\rm child}}{F}
   \ge \left(\frac{|\Omega|t}{|\pi_j(\Omega)-C|\,|D|}\right)^\theta .
\tag{1}
\]
Here a full parent rectangle in the selected chart is not needed provided masking the parent domain is feasible as a product cutoff. This holds in particular for any parent that specifies an independent allowed set in each of the three additive roles, including any parent given as a rectangle in one chart. Indeed the parent cutoff in that case is a product of three coordinate indicators, so its effect is also a product cutoff in the child. For an arbitrary parent \(\Omega\) the same Jensen formula applies if the child is allowed to inherit the parent mask as part of its reference family.

To prove (1), write \(S_a,M_a\) for masses of the intersections. Every point with \(i\in D\) has exactly \(|C|\) eligible centers. Therefore \(\sum_aS_a=\sum_a M_a=|C|t\). On each surviving child its inherited factor objective is at least
\[
F\left(\frac{|\Omega|}{|C||D|}\right)^\theta\frac{M_a}{S_a^{1-\theta}} .
\]
Use Jensen on the sum of \(S_a^{1-\theta}\) to select the claimed center. All roles also have the direct caps
\[
 S_i(x_i)\le e^J\,\frac{|\Omega\cap\{x_i\}|}{|\Omega|},\qquad J=\theta^{-1}\log(1/F),
\]
by Hölder in the tilt identity and equality of the role marginals.

In particular, from a balanced old box \(B\times B\), with \(B\) regular, a marginal density increment of size \(1+\epsilon\) relative to the atom scale \(1/|B|\) in any role yields a balanced child of shape \(D\times D\) if \(D\), up to translate, is sufficiently small inside \(B\). Choose \(j\) as one of the old base roles distinct from the incremented role, and \(C\) as the untranslated shape of \(D\). Then \(|\pi_j(\Omega)-C|=|B-C|\le(1+O(\epsilon))|B|\). In particular, this works when the incremented role is the derived role supported on \(B+B\). The relevant density scale in that role stays \(1/|B|\), rather than \(1/|B+B|\).

## Why balanced boxes change the repair problem

The balanced option removes the small-role support ratio in [Asymmetric Geometry Obstruction](AsymmetricGeometryObstruction.md), but the raw product-repair normalizer is even at a different scale. Take a cyclic group identified by the Chinese remainder theorem with \(\prod_{i\le r}\mathbb Z/n_i\), with coprime odd \(n_i\gg b_i\), and \(B=\prod_i[-m_i,m_i]\), \(b_i=2m_i+1\), \(m_i\ge1\). These are Bohr boxes with each frequency recording one coordinate; choose large enough parameters that regular dilates are available without meaningful change to the calculation. Take \(S\) uniform on \(B\times B\), the exact optimum when \(A\) is the complete box. Both base marginals are uniform and the sum marginal is triangular in each coordinate. All three actual atom marginals are at most \(1/|B|\). In particular the raw relative upper cuts using \(k_{ij}=|B|S_k(x_k)\) pass pointwise in every orientation.

Nevertheless reconstructing the product of these marginal probabilities on the actual additive surface has normalizer, relative to the \(XY\) independent baseline with kernel \(|B| S_Z(X+Y)\), exactly
\[
 |B|\sum_z S_Z(z)^2
   =\prod_{i=1}^r \left(\frac23+\frac{1}{3b_i^2}\right).
\tag{2}
\]
Indeed \(b_i^2 S_{Z_i}(z)=b_i-|z|\) for \(|z|\le b_i-1\); sum its squares. Hence the standard near-one reconstructed normalization cannot follow from these raw upper cuts even in the uniform balanced example. The actual \(XZ\) upper cuts also fail by a constant. In one coordinate \(Z_i>m_i\) forces \(X_i>0\), so the quotient of the actual rectangular mass by product marginal mass is \(1/S_{X_i}\{X_i>0\}>2\) on that rectangle, with fixed-size marginal masses for \(m_i\) large. The other coordinates are unconstrained in this test.

Balanced windows are therefore available at the potential level, but their graph repair must keep the geometric additive normalizer and may not assume independent pair structure in every orientation.
