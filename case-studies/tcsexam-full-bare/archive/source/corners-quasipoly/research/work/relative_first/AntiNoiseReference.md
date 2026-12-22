# Additive product reference with a large cross-codegree deficit

The upper simple bipartite moments alone do not give a relative first transfer. There are a positive product reference \(S\) on an actual binary additive plane and \(M=S\) with the following properties. Given any fixed polynomial edge budget in a parameter \(L\) tending to infinity, all those upper moments are \(1+o(1)\). Under \(M_{XY}\), the uncentered cross-codegree is below \(1/2\) with probability \(1-o(1)\). Under independent row labels in either adjacent pair, the probability of self-codegree above \(21/20\) is smaller than \(\exp[-P(L)]\) for any fixed polynomial \(P\). This example has corners, and its retained absolute pair cap exceeds the cap available in the interpolated caller.

## Common additive reference and exact pair marginals

Take \(G=\mathbf F_2^m\). In a single coordinate use sign variables \(X,Y,Z\in\{-1,1\}\), with \(Z=XY\) under the uniform additive plane. Relative to that plane put
\[
 f(X,Y,Z)=1-aX+aY+aZ
\]
for \(0<a<1/6\), and tensor independently over \(m\) coordinates. The one-bit density is positive and has mean one. The four functions \(1,X,Y,Z\) form a basis on the four additive points, so \(\log f\) is a sum of a constant and three single-role functions. The tensored law is therefore a product reference in the required additive sense. Its sign means in one coordinate are \((-a,a,a)\), and \(\mathbf E XY=\mathbf E Z=a\), \(\mathbf E XZ=a\), \(\mathbf E YZ=-a\).

Write \(\phi_i\) for the centered and variance-one sign of role \(i\), and \(c=a/(1-a)\). A tensor factor of a pair density against its own product marginals is
\[
 1+c\phi_X\phi_Y,\qquad
 1+c\phi_X\phi_Z,\qquad
 1-c\phi_Y\phi_Z
\]
for the respective pairs. Indeed their normalized covariance coefficients are \(c,c,-c\), and the centered tensor term is the only free parameter after fixing the one-bit marginals. All \(|\phi_i|\le2\).

## Upper moments

For any simple bipartite graph with \(e\) edges, expand its moment in one coordinate using these pair kernels. Each nonempty edge subset contributing a nonzero term must have no vertex of degree one by centering. Since the graph is simple and bipartite, the smallest such subset has at least four edges. The sum of absolute nonconstant contributions is at most
\[
 \sum_{j\ge4}\binom ej(4c)^j\le(4ec)^4 e^{4ec}.
\]
The full moment is at most \(\exp[m(4ec)^4 e^{4ec}]\). Choose \(m=\lceil e^L\rceil\) and \(a=m^{-3/10}\) for all sufficiently large \(L\). Then \(mc^4\) decreases exponentially in \(L\), and the upper bound becomes \(1+o(1)\) simultaneously for all graphs in any fixed polynomial edge budget.

## Cross and self codegrees

Take \(M=S\), so relative likelihood clipping removes nothing. Each pair density has exact row integral one. The crossed adjacent kernels integrate to the product
\[
 K_{uv}(x,y)=\prod_{\ell=1}^m(1-c^2\phi_X(x_\ell)\phi_Y(y_\ell)).
\]
On \(S_{XY}\), the factors are independent and the expectation of \(\phi_X\phi_Y\) in each coordinate is \(c\). A one-factor logarithm has expectation \(-c^3+O(c^4)\) and variance \(O(c^4)\) by its uniform \(O(c^2)\) bound and the second-order Taylor estimate. Since \(mc^3\) grows exponentially in \(L\) while \(mc^4\) decreases exponentially, the sum is below \(-\log2\) with probability \(1-o(1)\), by Chebyshev.

For independent rows in either adjacent pair, the self-codegree is
\[
 K_{u}(x,x')=\prod_{\ell=1}^m(1+c^2\phi_X(x_\ell)\phi_X(x'_\ell)),
\]
and the corresponding formula holds for \(Y\). The factors inside the product are independent and have mean one. Therefore the expectation of their log sum is nonpositive by Jensen. Each one-factor logarithm is in an interval of length \(O(c^2)\). Hoeffding gives
\[
 \Pr\bigl(K_u(x,x')>21/20\bigr)\le\exp[-C/(mc^4)]
\]
with an absolute \(C>0\), and likewise for \(Y\). This is below every fixed inverse exponential polynomial scale in \(L\). The same construction gives a reference triangle mean tending to zero. Each coordinate contributes \(1-c^3\) by expanding the three pair kernels and using the identities for the centered role signs against their product baseline.

A genuine relative likelihood scale \(e^L\) can be added without changing the reference moment bounds. Tensor all roles with a uniform additive plane on a binary space of size \(D=e^{2L+O(1)}\), with even dimension. Retain this reference and take the tilt uniform on \(Y=JX\), where both \(J\) and \(I+J\) are invertible. The relative \(L^2\) norm is multiplied by \(\sqrt D\). This optional tensor changes the self-codegree tail by introducing high equal-row spikes of independent mass \(1/D\), so the stronger negligible-self-tail claim above is for the untagged example. The untagged construction already invalidates a first transfer whose parameter \(L\) is any upper bound on the log-relative norms.

## Absolute cap and corner-free scope

For each adjacent pair, under its joint pair law \(S_{ij}\) the log likelihood against the product baseline is a sum with mean \(\Theta(mc^2)\) and variance \(O(mc^2)\). In one coordinate these assertions follow by Taylor-expanding \((1+t)\log(1+t)\) with \(t=\pm c\phi_i\phi_j\), using \(\mathbf E_{\mu_i\otimes\mu_j}t=0\), \(\mathbf E t^2=c^2\), and \(|t|\le4c\). The sum concentrates at its mean by Chebyshev. Thus retaining constant pair mass requires a logarithmic absolute cap \(\Omega(mc^2)\), exponential in \(L\) in this choice. In addition, the positive product law has full support and hence many corners. The obstruction applies to the upper-biclique-only first transfer even on genuine product references. A transfer using the polynomial logarithm of the cap, much larger adjacent test orders, actual corner-freeness, or some combination of these conditions stays open.

## A retained cap matching the first graph scale

The construction also has a parameter range with \(\log A=O(L^4)\) for the retained tilt and with every simple graph moment of upper order \(O(L)\) vertices bounded by any specified constant \(1+\epsilon\), \(\epsilon>0\). It suffices to replace \(m,a\) above by
\[
 m=\lceil C L^{12}\rceil,\qquad c=(10/m)^{1/3},\qquad a=c/(1+c),
\]
where \(C\) is a large constant depending on the vertex budget multiplier and the desired \(\epsilon\). In this range \(mc^3=10\), \(mc^2=\Theta(L^4)\), and \(mc^4=\Theta(L^{-4})\). Thus the cross-codegree converges in probability to \(e^{-10}\) under \(S_{XY}\). The self-codegree tail above any fixed threshold greater than one is at most \(\exp[-\Omega(L^4)]\) under independent row labels.

Here is the sharper graph moment count. For a simple graph on \(r\) labeled positions with \(r=O(L)\), consider its edge subsets of size \(k\) with no degree-one vertex. Such a subset uses at most \(k\) active vertices. Choose them, order the \(k\) edges arbitrarily and bound the number of endpoint lists by \(k^{2k}\). After division by \(k!\), the number of subsets is at most \(k (er k)^k\) for \(k\ge1\), where \(e\) in this bound is Euler's number. Each term has absolute value at most \((4c)^k\). Subsets of one or two edges contribute zero. In a tripartite graph the only possible contributing three-edge subset is a triangle. Its contribution is \(-c^3\), because at all three vertices its second centered moment is one and the three pair signs multiply to \(-1\). For any simple multipartite graph on the three roles, omitting these negative terms is an upper bound. For \(k\ge4\), use \(k\le r^2\) to get
\[
 \sum_{k\ge4} k(4er c k)^k
 \le (4er c)^4\sum_{k\ge4} k^5(4er^3c)^{k-4}
 =O((rc)^4).
\]
Here \(4er^3c=O(L^{-1})\), and the sum on the left ranges over at most the possible graph edge counts before extending the bound on the right to infinity. The argument includes all optional subgraphs, bipartite or tripartite. Independence of coordinates gives upper moment \(\exp[O(m(rc)^4)]\). Increasing \(C\) makes \(m(rc)^4\) as small as any fixed constant for all \(r\) up to its specified linear budget.

To impose an actual retained cap, restrict \(M=S\) on the additive points satisfying all three pair likelihood bounds \(s_{ij}\le A=\exp[C_1mc^2]\), with \(C_1\) a sufficiently large absolute constant. The preceding mean and variance bounds for the three log likelihoods show that the discarded mass is \(o(1)\). Keep the original \(S_i\) as baselines. Every projected retained pair kernel \(f_{ij}\) is at most \(s_{ij}\) and at most \(A\), because each pair determines the additive point. Its row and column integrals are at most one. The rows with integral below \(99/100\) have mass \(o(1)\) in their reference marginals. On the retained law, removing those rows and using the untrimmed cross-codegree bound leaves \(1-o(1)\) mass. On that set the normalized retained cross-codegree is at most \(100^2/99^2\) times the untrimmed cross-codegree, and hence below \(1/2\) on \(1-o(1)\) of its mass. Likewise a retained normalized self-codegree above \(21/20\) must be on two good rows and forces the original self-codegree above \((21/20)(99/100)^2>1\). Its independent row probability remains \(\exp[-\Omega(L^4)]\). Bad rows replaced by constant one have self-codegree one against every normalized good row.

This version matches the first comparison's logarithmic cap and its linear-order graph budget. It disproves replacing the signed first comparison by constant-precision upper graph moments of that same budget alone. It does not impose corner-freeness or the much larger \(O(L^4)\)-vertex biclique upper test used for the second positive comparison.

## Upper cuts at the final rectangle scale

The capped example also has upper relative cut factor \(1+o(1)\) on *every* pair rectangle of product measure at least \(\exp[-O(L^3)]\). For a one-bit pair, let \(g,h\ge0\) have respective marginal means one. The marginal atoms are at least \(1/3\), so \(g,h\le3\). For \(p=1+t\), \(0<t\le1\), the second derivative of \(s^p\) on \(0<s\le3\) is at least \(t/3\). Consequently
\[
 \|g\|_p^2\ge\mathbf E g^p
 \ge1+(t/6)\operatorname{Var}g
\]
and the same holds for \(h\). The one-bit kernel is \(1\pm c\phi_i\phi_j\). Cauchy–Schwarz for its centered term and then for a two-entry vector show
\[
 \mathbf E\,s_{ij}g h
 \le1+c\sqrt{\operatorname{Var}g\operatorname{Var}h}
 \le \sqrt{(1+c\operatorname{Var}g)(1+c\operatorname{Var}h)}
 \le \|g\|_p\|h\|_p
\]
with \(t=6c\). This gives the \(L^p\)-to-\(L^{p'}\) norm bound one by positivity and duality. Tensoring the operators preserves that norm bound by mixed-norm Minkowski, since \(p\le p'\). In two coordinates, apply the first operator at each second input label and swap the resulting \(L^{p'}\) outside \(L^p\) by Minkowski, then apply the second operator at each first output label. Induction gives the claim for \(m\) coordinates. Using normalized indicators shows the pair mass divided by product mass is at most \(\exp[6cB]\) whenever that product mass is at least \(e^{-B}\). In this example \(c=O(L^{-4})\). With \(B=O(L^3)\), this proves the claimed factor. With \(B\) at most a fixed multiple of \(L^4\), increasing the constant \(C\) in \(m\) makes the factor at most any chosen \(1+\epsilon\).

## Mixed-marginal stationarity can also hold

The capped version can satisfy the exact mixed-marginal identities \(M_i=(1-\Delta)S_i+\Delta a_i\) with the actual normalized product factors \(a_i\) of \(S\), for \(\Delta=o(1)\). This assertion concerns stationarity alone. The modified \(M\) is a positive law on the whole additive plane.

In one coordinate the normalized product factors \(a_i\) have sign means \((-a,a,a)+O(a^2)\). In fact the three log-potential coefficients are the coefficients of \(\log f\) in the uniform-plane orthogonal basis \(1,X,Y,Z\), hence differ from \((-a,a,a)\) by \(O(a^2)\) by the Taylor expansion of \(\log f\). A normalized factor \(\exp(b_i X)\) gives sign mean \(\tanh b_i=b_i+O(b_i^3)\). Write these three resulting means as \(\beta_i\). The one-bit additive law \(Q\) of uniform-plane density \(1+\beta_X X+\beta_Y Y+\beta_Z Z\) is positive for sufficiently small \(a\) and has exactly those sign means. Tensor over the coordinates and take \(M=(1-\Delta)S+\Delta Q\), which gives the asserted identities on the global marginals.

Each one-bit law \(Q\) differs in density from \(S\) by \(O(a^2)\) and \(S\) is bounded below there. Its one-bit squared \(L^2(S)\) likelihood is at most \(1+O(a^4)\). The global likelihood therefore has \(\mathbf E_S (dQ/dS-1)^2\le\exp[O(ma^4)]-1=o(1)\). This proves that \(M\) is \(o(1)\)-close in total variation to \(S\) and its relative \(L^2\) norm is \(1+o(1)\).

Discard the points with \(dQ/dS>2\), losing \(o(1)\) mass, and scale the remaining \(M\) by \(1/(1+\Delta)\), so that the resulting subprobability is dominated by \(S\). Then impose the three score caps from the previous section. The resulting retained law has mass \(1-o(1)\), has all the same pointwise upper bounds and is \(o(1)\)-close to \(S\) in total variation. Its good-row codegree obstructions follow from the same monotonicity and row normalization comparison as before. This realizes the mixed-marginal identities before trimming, with \(S\) still the original product reference. An actual indicator optimizer and actual corner-freeness are additional constraints that this example does not satisfy.
