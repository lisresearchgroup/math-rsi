# Positive transfer for the adaptive rectangle step

The adaptive second-side conversion in [CapFreeTriangle.md](../next_sparse/CapFreeTriangle.md) can use a single upper complete bipartite moment of the adjacent reference. Its bound is the constant 2. One uses the absolute cap on the retained tilt already proved in [the interpolation review](../../reviews/interpolation_review.md). The reference likelihood itself can be unbounded. The rectangle size and gain are those of the original conversion.

## A complete bipartite moment gives a positive comparison

Let \(P=\mu\otimes\nu\) and let \(s\ge0\) be a reference density. Denote by \(T_{r,r}(s)\) the simple \(K_{r,r}\) moment, with all vertex positions sampled independently. If \(T_{r,r}(s)\le 2\), then every rectangle satisfies
\[
 \int_{U\times V} s\,dP
 \le 2^{1/r^2}P(U\times V)^{1-1/r}.
 \tag{1}
\]
Indeed, restrict all row positions to \(U\) and all column positions to \(V\). In the resulting conditional product space, first integrate the independent row positions and apply Jensen for the \(r\)-th power in the column positions. Next apply Jensen to the rowwise column mean. This gives
\[
 T_{r,r}(s)\ge \mu(U)^r\nu(V)^r
   \left(\int s\,d(\mu|_U\otimes\nu|_V)\right)^{r^2}.
\]
Zero-mass rectangles satisfy (1) directly.

Let \(w\) have any probability law independent of the row and column positions in the product baseline. For nonnegative \(F(x,w)\le B_F\) and \(H(z,w)\le B_H\), layer cake in the two variables gives
\[
 \begin{aligned}
 \mathbb E_{x,z,w}s(x,z) F(x,w)H(z,w)
 &\le 2^{1/r^2}(B_F B_H)^{1/r}
    \bigl(\mathbb E_{x,z,w}F(x,w)H(z,w)\bigr)^{1-1/r}.
 \tag{2}
 \end{aligned}
\]
For each \(w\), apply (1) to the two level sets. For a function bounded by \(B\), Jensen for the power \(1-1/r\) bounds its integrated level-set probability to this power by \(B^{1/r}(\mathbb E f)^{1-1/r}\). Apply Jensen again over \(w\) to the product of the two conditional means. Both level-set comparisons require nonnegative profiles.

There is also a cut-only input for the adaptive step. Suppose \(s\) has both marginal densities one, and \(\int_{U\times V}s\,dP\le(1+\beta)P(U\times V)\) whenever \(P(U\times V)\ge\vartheta\). The two layer-cake integrals then give
\[
 \mathbb E\,sFH \le (1+\beta)\mathbb E\,FH + B_F B_H\sqrt{\vartheta}.
 \tag{3}
\]
A rectangle of product mass below \(\vartheta\) has reference mass at most the smaller marginal mass and hence at most \(\sqrt{\vartheta}\).

## Adaptive conversion from large self-codegrees

Let \(a(x,z)\ge0\) have row and column integrals at most one, with \(a\le Ks\), \(a\le A\), and \(A,K\ge1\). Suppose a set \(W\subset X^2\) of product mass at least \(w_*>0\) satisfies
\[
 \mathbb E_z a(x,z)a(x',z)>c_*=(99/100)^2(21/20)
 \quad\text{for }(x,x')\in W.
\]
Put \(Q=1/w_*\), \(R=4Q\), \(\sigma=10^{-3}\), \(j=\lceil 2\sigma^{-1}(1+\log K)\rceil\), and \(\tau=(\sigma/(2R^{j+1}))^2\), as in the original conversion. Assume \(T_{r,r}(s)\le2\) for
\[
 d=\frac{\log(2Q)}{j}+\log R+\log A,
 \qquad r=\left\lceil\frac{4(d+1)}{\sigma}\right\rceil .
 \tag{4}
\]
Then some rectangle of product mass at least \(\tau\) has \(a\)-mass greater than \(1+\sigma\) times its product mass.

To prove this, let \(q_W(x,x')=1_W(x,x')/(\mu\otimes\mu)(W)\), and let \(D(x')=\mathbb E_x q_W(x,x')\). The set \(D\ge 1/4\) has at least \(3/4\) of the mass of \(D\,d\mu\). Let \(\rho\) be the normalized density of this restriction, so \(\rho\le2Q\). On this set let \(h_{x'}(x)=q_W(x,x')/D(x')\), and set \(h_{x'}=1\) elsewhere. Each \(h_{x'}\) integrates to one and is bounded by \(R\). Write
\[
 t(x',z)=\mathbb E_x h_{x'}(x)a(x,z).
\]
The column bound gives \(t\le R\), and the codegree assumption gives \(\mathbb E\,\rho a t>c_*\).

Suppose the asserted rectangle does not exist. For any fixed \(x'\) and any column set \(V\), integrate the rectangle estimates for the level sets of \(h_{x'}\) against \(V\). Their small-product-mass contribution is at most \(R\sqrt\tau\) by the marginal upper bounds of \(a\). Thus
\[
 \int_V t(x',z)\,d\nu(z)\le(1+\sigma)\nu(V)+R\sqrt\tau.
\]
Taking \(V=\{t(x',\cdot)>1+2\sigma\}\) bounds its measure by \(R\sqrt\tau/\sigma\), so
\[
 \mathbb E\,\rho\,t^j\le(1+2\sigma)^j+
   R^{j+1}\sqrt\tau/\sigma=(1+2\sigma)^j+\tfrac12.
 \tag{5}
\]

Now use independent row positions \(w=(x_1,\ldots,x_j)\). In the notation of (2) take
\[
 F(x',w)=\rho(x')\prod_{\ell=1}^j h_{x'}(x_\ell),
 \qquad H(z,w)=\prod_{\ell=1}^j a(x_\ell,z).
\]
Both are nonnegative and \(B_F B_H=2Q R^j A^j=e^{jd}\) is an upper bound for the product of their separate suprema. The expectations in (2) are \(\mathbb E\,\rho s t^j\) and \(\mathbb E\,\rho t^j\), respectively. Since \(j\ge2/\sigma\), equations (2), (4) and (5) yield
\[
 \begin{aligned}
 \frac1j\log\mathbb E\,\rho s t^j
 &\le\frac{\log2}{jr^2}+\frac d r+
        \frac1j\log\!\bigl((1+2\sigma)^j+\tfrac12\bigr)\\
 &\le \frac{\sigma}{8}+\frac{\sigma}{4}
           +2\sigma+\frac{\sigma}{4}<3\sigma .
 \end{aligned}
\]
Here the factor \(1-1/r\) from (2) was dropped on the positive logarithm of the upper bound in (5). The measure with density \(\rho a\) has mass at most one. Hölder for this measure and \(a\le Ks\) give
\[
 c_*<\mathbb E\,\rho a t
 \le K^{1/j}(\mathbb E\,\rho s t^j)^{1/j}
 \le e^{(7/2)\sigma}.
\]
This contradicts \(c_*=1.029105\).

The cut-only comparison (3) also gives the conclusion when \(\beta\le\sigma\) and \(\vartheta\le e^{-2jd}/4\). In that case
\[
 \mathbb E\,\rho s t^j
 \le(1+\sigma)((1+2\sigma)^j+\tfrac12)+\tfrac12
 \le (1+2\sigma)^j(2+\tfrac32\sigma).
\]
The logarithm divided by \(j\) is less than \(3\sigma\), since \(j\ge2/\sigma\).

The adaptive step can use an unbalanced biclique. Write \(n_X,n_Z\) for its vertex counts, with \(2\le n_Z\le n_X\). The rectangle bound from the restricted moment now has exponents \(1-1/n_Z\) on \(\mu(U)\) and \(1-1/n_X\) on \(\nu(V)\), with leading constant \(2^{1/(n_Xn_Z)}\). For each \(w\), write \(f_w=\mathbb E_x F(x,w)\) and \(h_w=\mathbb E_z H(z,w)\). Here \(\mathbb E_w h_w=\mathbb E_z(\mathbb E_x a(x,z))^j\le1\). With \(\alpha=1-1/n_Z\) and \(\gamma=1-1/n_X\), Hölder and Jensen give
\[
 \mathbb E_w f_w^\alpha h_w^\gamma
 \le (\mathbb E_w f_wh_w)^\alpha
    (\mathbb E_w h_w^{1-n_Z/n_X})^{1/n_Z}
 \le (\mathbb E_w f_wh_w)^\alpha .
\]
If the exponents are equal, use Jensen directly. Thus the same comparison costs \(B_F^{1/n_Z}B_H^{1/n_X}\) in place of \((B_F B_H)^{1/r}\). It suffices to take \(n_Z\ge 8\sigma^{-1}(1+\log(B_F)/j)\) and \(n_X\ge \max(n_Z,8\sigma^{-1}(1+\log A))\). At the interpolated tilt this gives \(O((1+L)^2)\) columns and \(O((1+L)^4)\) rows for the adaptive step. Taking the smaller side of order \((1+L)^3\) also supplies the final upper cuts below.

## Effect on the interpolated gate

Use \(a=f_{XZ}\) or \(f_{YZ}\), the retained tilt pair kernel built in the interpolation review. Its proven absolute bound \(A\) satisfies \(\log A=O((1+L)/q)\), where \(q=\Delta/r_{\mathrm{tilt}}\). Here \(r_{\mathrm{tilt}}\) is the exponent of the interpolated potential and is separate from the graph parameter \(r\) in (4). The earlier codegree extraction gives \(\log Q=O((1+L)^2)\) and \(j=O(1+L)\). Consequently the replacement asks for a constant relative upper moment on a biclique with
\[
 r=O\bigl((1+L)^2+(1+L)/q\bigr)
\]
vertices on each side. At \(q\asymp(1+L)^{-3}\) this is \(O((1+L)^4)\), with \(O((1+L)^8)\) edges. The positive cut-only input instead asks for upper relative mixing at depth \(\log(1/\vartheta)=O((1+L)^3+(1+L)^2/q)\), of order \((1+L)^5\) at that choice of tilt.

The rectangle extracted by the conversion still has threshold \(\tau\) with \(\log(1/\tau)=O((1+L)^3)\). The same \(K_{r,r}\) condition also implies the reference upper cut bound needed in the final optimizer contradiction if \(r\) is enlarged so \(2\log(1/\tau)/r+\log 2/r^2\le\log(1+\beta)\), with that contradiction's fixed absolute \(\beta\). This follows from (1) for all rectangles of product mass at least \(\tau^2\), and keeps \(r=O((1+L)^4)\) at that tilt. The comparison replaces the signed optional \(K_{j+2,2}\) step and the final upper rectangle comparison. The initial cross-codegree step still uses signed centered profiles. Obtaining the upper biclique bound on the same reference is a separate acquisition problem.
