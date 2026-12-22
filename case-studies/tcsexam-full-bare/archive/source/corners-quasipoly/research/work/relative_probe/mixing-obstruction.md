# Pair upper cut mixing does not control likelihood tails at a weighted maximum

For arbitrarily large finite additive groups there are sets of density bounded away from zero, with actual global maximizers of the product-factor potential in the normalized closure, for which the following properties hold simultaneously as \(\theta=1-1/r\to0\).

- The reference S and A law M have identical one-coordinate marginals and satisfy the full product-test inequality for exponent r.
- On all three pairs and every rectangle of product-marginal mass at least any fixed positive threshold, \(S(E)\le(1+o(1))(\mu_i\otimes\mu_j)(E)\), uniformly in the rectangle. The threshold can also decrease like \(e^{-c/\theta}\) for a sufficiently small fixed c.
- The reference pair likelihood \(dS_{12}/d(\mu_1\otimes\mu_2)\) is \(e^{(1+o(1))/\theta}\) on a set of S-mass tending to one.

The sets of this construction are not corner-free. Thus the result only shows that the reference tail assumption in `conditional-transfer.md` needs additional input beyond this mixing, exact maximization, and a bounded initial density parameter. It leaves open exploiting corner-freeness to rule out such a reference.

## A thin arithmetic reference with mixing

Let \(H=\mathbb F_2^d\), \(n=|H|\), and put \(\theta=(\log n)^{-1/2}\). There is \(T\subset H\) of density \(\beta=e^{-\sqrt{\log n}}(1+o(1))\) whose normalized nontrivial character coefficients are all \(O(n^{-1/4}/\beta)\). To see this, let each point enter independently with probability \(b=e^{-\sqrt{\log n}}\). For each of the n characters, including the constant one, the centered signed sum of indicators deviates by more than \(n^{3/4}\) with probability at most \(2e^{-c\sqrt n}\). For completeness, a centered summand bounded in absolute value by 1 satisfies \(\mathbb E e^{uX}\le e^{C u^2}\) for \(|u|\le1\), from the Taylor bound \(e^{uX}\le1+uX+C u^2\). Independence and Markov at \(u=c' n^{-1/4}\) give both deviation bounds. A union bound over the characters works. The constant coefficient controls the size, and for the others the uncentered expectation is zero.

On \(H^2\), let \(A_0=\{(x,y):x+y\in T\}\). Its optimal value is \(F_0=\beta^\theta\), by Hölder, with equality for factors 1 in x,y and \(1_T\) in z. The induced law \(S_0=M_0\) is uniform on \(A_0\). Its x and y marginals are uniform on H, and z is uniform on T. The pairs x,z and y,z are exactly independent. For x,y the relative pair density is \(\beta^{-1}1_T(x+y)\). Character orthogonality gives, for any two sets U,V,
\[
 \big|\mathbb E_{x,y}1_U(x)1_V(y)[\beta^{-1}1_T(x+y)-1]\big|
 \le C n^{-1/4}\beta^{-1}\sqrt{\mu_{0,1}(U)\mu_{0,2}(V)}.
\]
Indeed the left side before the absolute value is a sum over nonconstant characters of the product of the three coefficients. Bound the normalized T coefficient by its supremum and use Cauchy–Schwarz and orthogonality for the U,V coefficients. The mixing error is in particular at most \(C n^{-1/4}/\beta\) for every rectangle. The x,y pair likelihood is nevertheless \(\beta^{-1}\) at every S-supported pair.

## A dense component of small weighted optimum

Fix \(\varepsilon=1/100\). There is \(A_1\subset H^2\) of density between \(\varepsilon/2\) and \(2\varepsilon\), with
\[
 F_1\le 2\varepsilon + (C\log n/n)^\theta
\]
for its global product-factor optimum. This bound follows by random sampling and controls arbitrary multiplicative weights, including those with arbitrarily large factor ratios.

For a product factor \(p(x,y)=w_1(x)w_2(y)w_3(x+y)\), the sets \(\{p>t\}\) at positive thresholds t, when factors are positive, are strict upper halfspaces of the forms \(a_x+b_y+c_{x+y}-v\) in the \(3n+1\) log parameters. The number of resulting subsets of \(H^2\) is at most \(\sum_{j=0}^{3n+1}\binom{n^2}{j}\le(n^2+1)^{3n+1}\). The arrangement bound follows by inserting hyperplanes one at a time. The count of newly split chambers is no more than the number of regions induced on the inserted hyperplane, so the region bound obeys the usual Pascal recurrence with initial value 1 in dimension zero and for zero hyperplanes. Any exact zeros in the forms can be made strictly negative by increasing the threshold slightly while preserving all positive signs, so chamber counts suffice. Zero factors give no additional subsets at positive thresholds, since a sufficiently small positive replacement preserves membership on the finite domain.

Include each \((x,y)\) in \(A_1\) independently with probability \(\varepsilon\). For any fixed set E of size m, Markov applied to \(2^{|A_1\cap E|}\) bounds the probability of more than \(2\varepsilon m\) points by \(e^{-(2\log 2-1)\varepsilon m}\). The bound on the number of level sets and a union bound imply that, with probability tending to 1, every such E of size at least \(C n\log n\) has at most \(2\varepsilon|E|\) selected points. Chebyshev also gives \(|A_1|\ge \varepsilon n^2/2\) with probability tending to 1. The full-domain level set supplies the density upper bound.

For any choice of p, integrate the indicators of its upper level sets. The levels having at least \(C n\log n\) points contribute at most \(2\varepsilon\mathbb E p\) to \(\mathbb E1_{A_1}p\). The union of levels having fewer points has at most \(C n\log n\) points, because the level sets are nested and there are finitely many distinct ones. Those levels contribute at most \(\mathbb E p1_D\) for this union D, which by Hölder is at most \((C\log n/n)^\theta \|p\|_r\). Since \(\mathbb E p\le\|p\|_r\), the asserted bound follows, and continuity extends it to the normalized factor closure.

## Combine two compatible quotient cells

Let \(G=H\times\mathbb Z/5\mathbb Z\). In the cell with x and y quotient coordinate 0 and z quotient coordinate 0, take the lifted set \(A_0\). In the cell with x and y quotient coordinate 1 and z quotient coordinate 2, take the lifted set \(A_1\). Put \(A\) equal to their union. Its initial density \((\beta+|A_1|/n^2)/25\) is bounded below by \(\varepsilon/50\) and above by a fixed constant less than 1. When maximizing F, one may restrict the x and y factors to quotient labels 0,1 and the z factor to labels 0,2. This leaves the numerator fixed and can only decrease the denominator. The only additive cells among these factors' supports are the two specified ones, because a mixed pair sums to quotient label 1.

For normalized shapes in the two cells, let \(t_j\) be the r-norm of the product of their unnormalized factors in cell j. Their relative scales are independent, since one can rescale the x factor in each cell independently. The supremum over the two norms is therefore
\[
 \max F=25^{-\theta}\max_{t_0,t_1\ge0}
 \frac{t_0F_0+t_1F_1}{(t_0^r+t_1^r)^{1/r}}
 =25^{-\theta}(F_0^q+F_1^q)^{1/q},\qquad q=1/\theta.
\]
The equality in Hölder gives the maximizing reference component probabilities \(\lambda_j=F_j^q/(F_0^q+F_1^q)\). A maximizing closure point in either component can be realized by convergent normalized factor sequences, rescaled as prescribed, so the formula supplies a true global maximum in the closure. Its positive tilts give equality of all marginals and the full product-test inequality by maximality. Take the thin component shape described above. Since \(F_0\to e^{-1}\) and \(F_1\le2\varepsilon+o(1)\), one has \(\lambda_1\le e^{-c/\theta}\) for some absolute positive c and large n.

For any pair and rectangle E, write \(P(E)\) for the product of the full marginals. If the marginal masses of its two sides in the thin component are \(u,v\), then \(P(E)\ge\lambda_0^2uv\). The preceding thin-component bounds give
\[
 S(E)\le\lambda_0uv + C n^{-1/4}/\beta +\lambda_1
 \le \lambda_0^{-1}P(E)+ C n^{-1/4}/\beta +\lambda_1.
\]
This proves the claimed rectangle mixing. For an x,y pair in the thin component having x+y in T, the S point mass is \(\lambda_0/(\beta n^2)\) while the product marginal mass is \(\lambda_0^2/n^2\). Thus its likelihood is \(1/(\beta\lambda_0)=e^{(1+o(1))/\theta}\), and these pairs have total S mass \(\lambda_0\to1\).

The construction concentrates the optimal reference on a thin full arithmetic slice, using a dense component to keep the initial density fixed. The mixed arithmetic incidence denominator need not fluctuate on large cuts, yet the typical likelihood of an individual reference edge can reach the inverse-\(\theta\) exponential scale. In the thin component A contains many corners: distinct z,z' in T give the step from a point with sum z to both other points with sum z'.
