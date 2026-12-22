# Exact scope of a small-corner-count obstruction with near-uniform degrees

For each fixed positive integer \(r\), put \(q=3^r\), \(m=2^r\), \(\delta=m/q^2\), and \(\rho=q/m^2=(3/4)^r\). For arbitrarily large binary vector groups \(G=\mathbb F_2^d\), \(n=|G|\), there are examples \(A\subseteq G^2\) with all the following properties. Errors \(o(1)\) below tend to zero as \(d\to\infty\) with \(r\) fixed.

1. The actual density is \((1+o(1))\delta\), and every first, second and sum fiber has cardinality \((1+o(1))\delta n\), uniformly.
2. Every affine subspace of \(G^2\) of codimension at most \(d/4\) has relative \(A\)-density \((1+o(1))\delta\), uniformly. In particular no compatible pair of affine subgroup cosets of codimension at most \(d/8\) in \(G\) can increase the density by a fixed factor.
3. For each nonzero \(h\), each of the three pair counts
\[
 n^{-2}\sum_{x,y} 1_A(x,y)1_A((x,y)+t),\qquad t\in\{(h,0),(0,h),(h,-h)\},
\]
equals \(\delta^2+o(1)\), uniformly in \(h\). The contracted Gram kernel of any of the three normalized pair projections in either orientation is \(1+o(1)\) off the zero displacement. In particular its centered \(L^p\) norm tends to zero for every fixed \(p\).
4. Writing \(C(A)\) for the number of ordered corners with nonzero step, one has
\[
 C(A)=(1+o(1))\delta^3\rho\,n^3 .
\]
Thus for arbitrarily large \(r\) one can make the relative corner count arbitrarily small, despite properties 1–3. The sets have corners. In particular the result does not address the regime \(C(A)=0\).

## Random independently colored roles

Let \(K=\mathbb F_3^r\), \(D=\{0,1\}^r\), and put
\[
 F=\{(a,b,c)\in K^3 : a+b=c,\ a-b\in D\}.
\]
The underlying tag set \(C=\{(a,b):a-b\in D\}\) is corner-free, since any nonzero corner gives all three terms of a nonconstant three-term progression in \(D\). Each tag vertex of each role lies in exactly \(m\) triples of \(F\). In the sum role this uses invertibility of doubling. Each pair of tag roles has at most one completion, and its three pair projections form no triangles other than their designated triples: if all three graph edges exist and \(c\ne a+b\), the step \(c-a-b\) gives a corner in \(C\).

Choose a tag independently and uniformly in \(K\) for each vertex in each of the three roles of \(G\). Write the tag maps as \(\alpha,\beta,\gamma:G\to K\), without requiring any additive compatibility. Accept \((x,y)\) exactly when
\[
 (\alpha(x),\beta(y),\gamma(x+y))\in F.
\]
Each point is accepted with probability \(qm/q^3=\delta\). On fixing one role vertex and its tag, the other two tags are independent for each incident pair, and the probability of acceptance is \(m/q^2=\delta\). Distinct incident pairs use disjoint variables in the other two roles. Thus each of the \(3n\) fiber counts has distribution \(\operatorname{Bin}(n,\delta)\), giving property 1 by a union bound.

For any nonzero \(h\), two points separated by one of the three specified vectors have one equal role vertex and distinct other role vertices. The two acceptance events are conditionally independent given the one shared tag, each of conditional probability \(\delta\). Thus every summand in property 3 has expectation \(\delta^2\). In a normalized Gram kernel for a pair of roles, averaging the codegree of rows indexed by a fixed displacement and normalizing by their two row degrees is exactly one of those directional autocorrelations divided, within \(1+o(1)\), by \(\delta^2\). The value at zero is bounded uniformly for fixed \(r\).

For a nonzero physical corner put \(z=x+y\). Its six tags are \((a,a')=(\alpha(x),\alpha(x+h))\), \((b,b')=(\beta(y),\beta(y+h))\), \((c,c')=(\gamma(z),\gamma(z+h))\), independent and uniform. For the corner to be accepted the three triples in \(F\) must be \((a,b,c),(a',b,c'),(a,b',c')\). These imply the three tag edges \((a,b),(a,c'),(b,c')\), so \((a,b,c')\in F\). Pair uniqueness then gives \(c=c'\), \(a=a'\), \(b=b'\). Conversely equality of the repeated tags and \((a,b,c)\in F\) suffices. There are \(qm\) accepting tag assignments out of \(q^6\), giving probability \(\delta/q^3=\delta^3\rho\). Hence \(\mathbb E C(A)=\delta^3\rho n^2(n-1)\).

## Uniform concentration and compatible arithmetic cuts

Changing one of the \(3n\) tags can change at most \(n\) point-acceptance indicators, at most \(2n\) summands in any one directional pair count, and at most \(3n^2\) summands in the ordered corner count. For a function of independent variables with coordinate change bounds \(c_i\), the elementary Doob martingale estimate gives
\[
 \Pr(|Z-\mathbb E Z|\ge t)\le 2\exp(-2t^2/\textstyle\sum_i c_i^2).
\]
Indeed each conditional expected-value martingale increment, conditionally on its past, has range length at most the corresponding \(c_i\); applying the exponential-moment bound for a centered variable in an interval and optimizing proves the displayed estimate.

Use errors \(n^{-1/10}n^2\) on all \(3(n-1)\) unnormalized directional pair counts, and \(n^{-1/10}n^3\) on the unnormalized corner count. Each failure probability is at most \(2\exp(-c n^{4/5})\) with a numerical \(c>0\). This proves properties 3–4 simultaneously with probability tending to one, since \(\delta,\rho\) are fixed as \(n\to\infty\).

For each fixed affine subspace \(U\subseteq G^2\) of codimension at most \(d/4\), \(\mathbb E|A\cap U|=\delta|U|\) and a tag changes this count by at most \(n\). Take \(t=n^{-1/10}|U|\). Since \(|U|\ge n^{7/4}\), the failure probability is at most \(2\exp(-c n^{3/10})\). There are at most \(2^{O(d^2)}\) affine subspaces, by describing each one by at most \(2d\) linear equations. Thus every such \(U\) satisfies property 2 simultaneously. This completes the construction.

## Scope and quantitative limit of this construction

The example negates an implication from near-uniform degrees and a fixed small *relative* corner count to either a density increment on a compatible affine region of polynomial-logarithmic codimension or a large one-variable contracted Gram moment. Here \(\rho=\delta^{\log(4/3)/\log(9/2)}\), and \(n\) can be taken arbitrarily large at each such density. In contrast an actual corner-free set has only trivial corners, of relative normalized count \(1/(\delta^2n)\). The example does not reach this quantitative scale.

More generally, the independent-label construction for any \(0\le f\le1\) on a product of three tag spaces and point-acceptance rule \(f\) cannot even reach relative corner count below \(\delta=\mathbb E f\), if distinct points use independent Bernoulli decisions conditional on their tags. Put \(f_{ij}=\mathbb E[f\mid i,j]\) on each of the three product-role pairs. The nonzero physical corner probability is \(\mathbb E f_{12}f_{13}f_{23}\), by independence of the three unshared tag variables and the conditional decisions. Under the law of density \(f/\delta\), the expectation of \(\log f_{ij}\) is \(\log\delta+D(f_{ij}/\delta\Vert1)\ge\log\delta\). Thus
\[
 \mathbb E f_{12}f_{13}f_{23}\ge
 \mathbb E f\, f_{12}f_{13}f_{23}\ge \delta^4
\]
by Jensen. This explains why this obstruction does not yield a route to exact corner-free sets at comparable density.

## All acyclic role-incidence tests also have the random value

The same examples can have the random count for all bounded-size affine tests whose role-incidence pattern is a forest. Here a test is a list of \(k\) points \((L_i(u),M_i(u))\) with \(u\in G^t\), where \(L_i,M_i\) are affine forms with binary scalar coefficients and values in \(G\). Require the three forms \(L_i,M_i,L_i+M_i\) of each point to be nonconstant. The role-incidence pattern has a vertex for each test point and a vertex for each distinct form in each role separately. A point is joined to its three role forms. Assume this bipartite graph is a forest.

At all but \(O(k^2/n)\) of parameter values \(u\), distinct forms in the same role give distinct actual vertices of \(G\). Indeed their difference is either a nonzero constant or a nonconstant binary affine form, which is zero on only \(1/n\) of the parameter space. On the remaining parameters, the tags are independent except for actual shared role vertices. The expected product of the \(k\) acceptance indicators is \(\delta^k\). In a forest with point degree three, some point vertex has at least two role neighbors of degree one. One way to see this is to orient the tree away from an arbitrary point root and choose a deepest point. Integrate the tags of its two private role vertices using the constant degree of \(F\). Conditional on the remaining shared tag, the expected acceptance of this point is \(\delta\). Deleting it and unused vertices preserves the forest property, so iteration gives \(\delta^k\). The \(O(k^2/n)\) exceptional parameters alter the full average by at most that amount.

Changing one tag changes at most \(k n^{t-1}\) summands in the unnormalized test count, since a specified value of a nonconstant binary affine form has exactly \(n^{t-1}\) preimages. The same martingale estimate then bounds failure at absolute normalized error \(n^{-1/10}\) by \(2\exp(-c n^{4/5}/k^2)\). For fixed bounds on \(k,t\), the number of possible tests is polynomial in \(n\), since the scalar coefficients have finitely many possibilities and the affine constants have at most \(n^{2k}\) possibilities. All these tests can therefore have count \(\delta^k+o(1)\) at the same time. The corner incidence pattern itself has a six-cycle through the three shared roles. This is the cycle detected by the tag triangles and not by the acyclic tests.
