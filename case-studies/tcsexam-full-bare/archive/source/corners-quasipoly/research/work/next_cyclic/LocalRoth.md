# A local moment proof for odd cyclic groups

This is a mathematical derivation within the Bare trial. The claimed quantitative estimate is that every nonempty three-term-progression-free set \(A\) in a finite odd-order abelian group \(G\), of density \(\delta\), satisfies
\[
 \log |G|\le C(1+\log(1/\delta))^{12}
\]
for an absolute \(C\). A forbidden progression is \(u-v,u,u+v\) with \(v\ne0\). The proof only uses odd order to make multiplication by two an automorphism. This estimate treats a full arithmetic hull by diagonal restriction, as proved separately in [FullHulls.md](FullHulls.md). It does not address arbitrary corner-free sets.

Throughout, sums of functions and Fourier transforms use normalized uniform measure on \(G\), except when written as an explicit cardinal sum. For a nonempty set \(S\), \(\mu_S\) denotes the density \(1_S/(|S|/|G|)\). The correlation \(f\circ f\) denotes \(f*\widetilde f\) for real \(f\), with \(\widetilde f(x)=f(-x)\). Its Fourier coefficients are \(|\widehat f|^2\). A set's density in a translate is its relative cardinality in that translate.

## Bohr sets and their elementary estimates

For a list of unitary characters \(\chi_i\), \(1\le i\le r\), and positive widths \(w_i\le1/4\), define
\[
 B_\lambda=\{x:\|\chi_i(x)\|\le \lambda w_i\ \text{for every }i\},
\]
where \(\|\cdot\|\) denotes angular distance in \(\mathbb R/\mathbb Z\). Write \(B=B_1\) and \(r_*=\max(1,r)\). Thus \(B_\lambda+B_\eta\subseteq B_{\lambda+\eta}\). A regular Bohr set in this proof means that for \(|u|\le1/(K_0r_*)\), with one absolute \(K_0\),
\[
  1-K_0r_*|u|\le |B_{1+u}|/|B|\le1+K_0r_*|u|.
\]
Changing \(K_0\) by an absolute factor is harmless. In particular for \(h\in B_\eta\), with \(\eta\le1/(K_0r_*)\),
\[
 |(B+h)\mathbin{\triangle} B|\le 2K_0 r_*\eta |B|.
\]
Indeed the intersection contains \(B_{1-\eta}\).

Every specified dilate \(B_\lambda\) with \(\lambda\le1\) has a regular dilate with parameter in \([\lambda/2,\lambda]\). Here are details for existence. Partition each phase interval for \(B_{\lambda v}\) into subintervals of width at most \(\lambda u w_i\), for fixed \(0<u<v\le2\). The difference of any two elements in one joint cell lies in \(B_{\lambda u}\). Thus
\[
 |B_{\lambda v}|\le (1+2v/u)^r |B_{\lambda u}|.
\]
In particular the variation of \(F(s)=\log|B_{\lambda e^s}|\) on \([-\log4,\log 2]\) is at most \(r\log 17\). There is \(s\in[-\log2,0]\) for which \(|F(s+h)-F(s)|\le K r_* |h|\) for all \(|h|\le1/10\), for one absolute \(K\). To see this, place the jump masses of the nondecreasing finite step function \(F\) on that larger interval. Each bad \(s\) is contained in a centered open interval of radius \(2|h|\) having jump mass greater than \(Kr_*|h|\). A finite family of such intervals has union length at most three times the sum of lengths of a disjoint greedy longest-first subfamily. The latter sum is at most \(4r\log(17)/(Kr_*)\) by disjointness and the mass bound. The same bound on the length of the open union follows by finite subcovers of compact subsets. Take \(K\) large enough that the union cannot cover \([-\log 2,0]\). At the chosen \(s\), use \(|\log(1+u)|\le2|u|\) and exponentiate. This gives a fixed \(K_0\) as required.

There is also the uniform bound \(|B|/|G|\ge (\min_i w_i/2)^r\) for \(r>0\), by partitioning all character coordinates into arcs of length at most \(w_i\) and taking differences from a fixed point of the largest joint cell. For the empty character list this ratio is one.

## Relative large spectrum on a regular Bohr set

Let \(E\) be a regular Bohr set of rank \(r\) and \(P\subseteq E\) with relative density \(v>0\). Put \(\mathcal S=\{\chi:|\widehat\mu_P(\chi)|\ge1/2\}\). For \(0<\rho<1/10\) there is a regular Bohr set \(H\subseteq E\), obtained by shrinking the \(E\)-widths by a factor at least
\[
 \frac{c\rho}{r_*^2(1+\log(1/v))}
\]
and adding \(O(1+\log(1/v))\) characters of widths at least \(c\rho/(1+\log(1/v))\), such that \(|1-\chi(h)|\le\rho\) for every \(\chi\in\mathcal S,\ h\in H\).

To prove this let \(m=\lceil64\log(8/v)\rceil\), take a regular dilate \(E_0\) of \(E\) with factor between \(c/(2r_*m)\) and \(c/(r_*m)\), and take \(E^+=E_{1+c/r_*}\). Fix \(c>0\) sufficiently small in terms of \(K_0\). The probability density \(\nu_0=\mu_{E^+}*\mu_{E_0}^{*m}\) is constant \(1/\mu_G(E^+)\) on \(E\), where \(\mu_G(E^+)=|E^+|/|G|\le 2|E|/|G|\). This follows from \(E-mE_0\subset E^+\). Its Fourier coefficient has absolute value at most \(2^{-m}\) off \(\mathcal T=\{\chi:|\widehat\mu_{E_0}(\chi)|\ge1/2\}\).

Choose a maximal \(\Lambda\subseteq\mathcal S\) whose every nonempty signed product with exponents in \(\{-1,0,1\}\) lies outside \(\mathcal T\). If \(|\Lambda|\ge m\), use \(m\) of its elements and phases \(\zeta_\lambda\) so that \(\mathbb E_P\Re(\zeta_\lambda\lambda)\ge1/2\). Consider the Riesz product \(Q=\prod_\lambda(1+\Re(\zeta_\lambda\lambda)/4)\). Expansion and the bound for \(\widehat{\nu_0}\) give \(\mathbb E_G \nu_0 Q\le1+2^{-m}(5/4)^m<2\). Jensen on \(P\), with \(\log(1+x/4)\ge x/4-1/16\) for \(|x|\le1\), gives \(\mathbb E_P Q\ge \exp(m/16)\). The part of \(\nu_0\) on \(P\) has mass at least \(v/2\), contradicting the preceding bound. Thus \(|\Lambda|<m\).

By maximality, each \(\chi\in\mathcal S\) is a signed product of elements of \(\Lambda\) times an element of \(\mathcal T\). For \(\chi\in\Lambda\) use width \(\rho/(20m)\). For \(\psi\in\mathcal T\) and \(h\) in the \(c\rho/r_*\) dilate of \(E_0\), use
\[
 |1-\psi(h)|\,|\widehat\mu_{E_0}(\psi)|
   \le \|\tau_h\mu_{E_0}-\mu_{E_0}\|_1
   \le 2K_0c\rho.
\]
The character telescoping bound for the product gives \(|1-\chi(h)|\le\rho\) after choosing the absolute constant \(c\) smaller. Finally make this Bohr set regular with an additional factor at most two in the width shrink. These losses have the stated estimates.

## Translating an average of a bounded test

Let \(C\) be regular of rank \(r\), let \(T\subseteq C\) have relative density \(t>0\), and let \(D\subseteq G\). Fix an absolute tolerance \(\epsilon>0\). There is a regular Bohr \(H\), with
\[
 \begin{split}
 \operatorname{rank}(H)&\le r+O_\epsilon((1+\log(1/t))^4),\\
 \log(1/w_{\min}(H))
 &\le \log(1/w_{\min}(C))
   +O_\epsilon(1+\log(1/t)+\log(r+1)),
 \end{split}
\]
such that
\[
 \mathbb E_{x,y\in T,\,h\in H}1_D(y-x+h)
 \ge \mathbb E_{x,y\in T}1_D(y-x)-\epsilon.
\]
Use \(w_{\min}=1/4\) for the empty list throughout. The width estimate is interpreted as the maximum over old and added coordinates after the construction.

Set \(F=1_D*\mu_T\), \(q=\max(2,\lceil\log(1/t)\rceil)\), and take \(\kappa=\lceil C_\epsilon(1+\log(1/t))\rceil\). Put \(\rho=c\epsilon\sqrt{t}\) with \(c>0\) sufficiently small. In particular we may require \(2^{1-2\kappa}\le c\epsilon\sqrt t\). Choose a regular dilate \(E\) of \(C\) with factor \(\lambda_E\) between \(c_1/(2r_*\kappa)\) and \(c_1/(r_*\kappa)\) where \(c_1\) is small in terms of \(K_0\). Put \(C^+=C_{1+4\kappa\lambda_E}\), so \(|C^+|\le 2|C|\).

Draw an independent tuple \(\mathbf z=(z_1,\ldots,z_\ell)\) from \(T\) and write \(F_{\mathbf z}(u)=\ell^{-1}\sum_i1_D(u-z_i)\). For each \(u\) the mean is \(F(u)\). The bounded independent-summand exponential estimate, integrated in its tail, gives
\[
 \mathbb E_{\mathbf z}|F_{\mathbf z}(u)-F(u)|^q
 \le \bigl(K\sqrt{q/\ell}\bigr)^q.
\]
One elementary derivation uses \(\Pr(|\bar Z-\mathbb E\bar Z|\ge s)\le2\exp(-2\ell s^2)\), from the exponential-moment bound for a random variable in \([0,1]\) and independence, and integrates \(q\int_0^\infty s^{q-1}\Pr(|\bar Z-\mathbb E\bar Z|\ge s)\,ds\). For integer \(q\), the bound follows from the recursion for the integrals of \(s^j e^{-s^2}\) by integration by parts. Averaging over \(u\in C^+\) and applying Markov, at least half the tuples have \(L^q(\mu_{C^+})\) error at most \(2K\sqrt{q/\ell}\). With \(\ell=\lceil C'\epsilon^{-2}q\kappa^2\rceil\) the error is at most \(c_2\epsilon/\kappa\), where \(c_2\) can be prescribed as a small absolute constant. Call these tuples good.

For each \(p\in E\), the translates of good tuples by \(p\) lie in \((C+E)^\ell\). Averaging over tuples in \((C+E)^\ell\) gives one tuple \(\mathbf w\) and a set \(P\subseteq E\), of relative density at least \((|T|/|C+E|)^\ell/2\ge (t/2)^\ell/2\), such that \(\mathbf w-p\) is good for every \(p\in P\). Write \(d=p-p'\) for \(p,p'\in P\). The empirical functions satisfy \(F_{\mathbf w-p'}(u)=F_{\mathbf w-p}(u-d)\). For a translate of \(T\) such that both \(u,u-d\) lie in \(C^+\) throughout, Hölder bounds the averaged absolute error \(|F(u)-F(u-d)|\) by
\[
 2(|C^+|/|T|)^{1/q} c_2\epsilon/\kappa
 \le 4e c_2\epsilon/\kappa .
\]
Successive translates by up to \(\kappa\) elements of \(P-P\), with one additional translate from any subset of \(E\), have all intermediary arguments in \(C^+\). Thus telescoping for \(\nu=(\mu_P\circ\mu_P)^{*\kappa}\) gives both
\[
 \left|\mathbb E_T(F-F*\nu)\right|\le4e c_2\epsilon,
 \qquad
 \left|\mathbb E_T (F-F*\nu)*\mu_{H'}\right|\le4e c_2\epsilon
 \quad(H'\subseteq E,\ H'\ne\varnothing).
\]
Here \(\mathbb E_T\) means evaluation averaged over \(T\).

Apply the relative large-spectrum estimate to \(P\) in \(E\) with tolerance \(\rho\) and take \(H\subseteq E\) as given there. On the large spectrum, \(|1-\widehat\mu_H|\le\rho\), while off it \(|\widehat\nu|\le2^{-2\kappa}\). To compare the inner terms from the last two inequalities, put \(F_0=1_{C^+}F\). It agrees with \(F\) at every argument occurring in the expectations over \(T\) against \(\nu\) and \(\nu*\mu_H\). Fourier inversion and Cauchy–Schwarz therefore give
\[
 \begin{split}
 \left|\mathbb E_T(F*\nu-F*\nu*\mu_H)\right|
 &=\left|\mathbb E_T(F_0*\nu-F_0*\nu*\mu_H)\right|\\
 &\le(\rho+2^{1-2\kappa})\|F_0\|_2\|\mu_T\|_2
 \le(\rho+2^{1-2\kappa})\sqrt{2/t}.
 \end{split}
\]
This uses the cutoff only for the Fourier comparison. At this step using the global \(\|F\|_2\) would introduce an unwanted dependence on \(|G|/|C|\). Our choices make the last bound at most \(\epsilon/4\), and \(c_2\) can make the two telescoping errors together at most \(\epsilon/2\). Symmetry of \(H\) allows the plus sign in the conclusion.

The dimension and width estimates follow from \(\ell=O_\epsilon((1+\log(1/t))^3)\), \(\log(1/\mu_E(P))=O_\epsilon((1+\log(1/t))^4)\), and \(\log(1/\rho)=O_\epsilon(1+\log(1/t))\). The shrink for \(E\) costs \(O_\epsilon(1+\log(r+1)+\log(1+\log(1/t)))\) in the logarithm of inverse widths. The relative large-spectrum step has the same form of logarithmic shrink, plus \(\log(1/\rho)\).

## A localized density increment for progression-free sets

Suppose \(B\) is a regular Bohr set and \(A\subseteq B\) is progression-free of positive relative density \(\alpha\). Set \(a=1+\log(1/\alpha)\). There are absolute constants \(c>0,C\) such that either
\[
 \log|G|\le C r_*(1+\log(1/w_{\min}(B))+\log(r_*+1)+a),
 \tag{1}
\]
or \(A\) has density at least \((1+c)\alpha\) in a translate of a regular Bohr set of rank at most \(r+Ca^8\), with logarithm of inverse minimum width at most
\[
 \log(1/w_{\min}(B))+C(a^2+\log(r_*+1)).
 \tag{2}
\]
A translate can be pulled back to that Bohr set for iteration.

### Picking a common center

For definiteness take \(\eta=10^{-4}\) and \(c=10^{-6}\). Let \(B_1\) be a regular dilate of \(B\) with parameter \(\lambda_1\asymp 1/r_*\), with a sufficiently small absolute proportionality constant that
\[
 |B_{1+\lambda_1}|/|B|\le 1+c .
\]
In this paragraph \(B_1\) denotes the newly chosen set, and \(B_{1+\lambda_1}\) denotes the specified enlargement of the original \(B\). Let \(C\) be a regular dilate of the chosen \(B_1\) with parameter \(\lambda_2\asymp\alpha/r_*\). Its proportionality constant is sufficiently small that
\[
 |(B_1+d)\mathbin{\triangle}B_1|
 \le \eta(1-\eta)\alpha |B_1|
 \qquad(d\in 2(C-C)).
 \tag{3}
\]
Here \(2(C-C)\) denotes the image under algebraic doubling, and it is contained in the dilate of \(B_1\) with parameter \(4\lambda_2\). Also assume the size of the \(1+2\lambda_2\) dilate of \(B_1\) is at most \(2|B_1|\).

If any translate of \(B_1\) or \(C\) already gives density \(\ge(1+c)\alpha\), the resulting step meets the rank and width requirements. Otherwise, for \(u\) uniform in \(B_{1+\lambda_1}\) of the original set, both variables
\[
 \mathbb E_{x\in B_1} 1_A(u+x),\qquad
 \mathbb E_{x,y\in C} 1_A(u+y-x)
\]
have average \(|A|/|B_{1+\lambda_1}|\ge(1-c)\alpha\). The shifts \(B_1\) and \(C-C\) lie in the \(\lambda_1\) dilate of the original \(B\), so for each shift all possible \(u\) contributing to \(A\) are in the averaging domain. All values of both variables are at most \((1+c)\alpha\). For the second variable this follows by first averaging over \(y\in C\) for each fixed \(x\). A variable in this range with that average is at least \((1-\eta)\alpha\) except on a fraction at most \(2c/(c+\eta)<1/4\) of the centers. Choose one center \(u\) good for both.

Put \(A_1=(A-u)\cap B_1\), let \(\beta=|A_1|/|B_1|\ge(1-\eta)\alpha\), and let \(\nu=\mu_{2\cdot C}\circ\mu_{2\cdot C}\), where \(2\cdot C\) is the image under doubling. As doubling is bijective, \(\nu\) is the law of \(d=2(y-x)\) for \(x,y\in C\). Its Fourier coefficients are nonnegative and
\[
 \nu\{d: u+d/2\in A\}\ge(1-\eta)\alpha.
 \tag{4}
\]
If \(|B_1|<20\beta^{-2}\), the elementary lower bound for the ambient density of \(B_1\) gives (1), because its widths are at least a fixed multiple of \(w_{\min}(B)/r_*\). Assume \(|B_1|\ge20\beta^{-2}\) below.

### Signed deficit and positive moments

Write \(g=1_{A_1}-\beta 1_{B_1}\). Consider the normalized correlations
\[
 L(d)=\frac{\sum_x g(x)g(d-x)}{\beta^2|B_1|},\qquad
 K(d)=\frac{\sum_x g(x)g(x+d)}{\beta^2|B_1|},\qquad
 f(d)=\frac{|A_1\cap(A_1-d)|}{\beta^2|B_1|}.
\]
On \(d\) with \(u+d/2\in A\), the uncentered numerator in \(L\) has at most one contribution. Otherwise \(u+x,u+d/2,u+d-x\) is a forbidden progression. By (3), each normalized mixed sum of \(1_{A_1}\) and \(1_{B_1}\) that is subtracted in the expansion of \(L\) is at least \(1-\eta\). Here each mixed sum is divided by \(\beta|B_1|\), and symmetry of \(B_1\) makes (3) apply also to the argument \(d-x\). The normalized \(B_1\)-self sum is at most one. Hence \(L(d)\le 1/20-2(1-\eta)+1\le-0.9\) on the event in (4). For an even \(p\ge\max(C_0,\log(2/\alpha))\) we get \(\mathbb E_\nu L^p\ge (1/4)^p\), since the event has mass at least \(\alpha/2\) and \((\alpha/2)^{1/p}\ge e^{-1}\).

Fourier expansion transfers this to \(\mathbb E_\nu K^p\ge(1/4)^p\). Indeed \(\widehat L\) is the common positive normalization times \(\widehat g^2\), \(\widehat K\) is that normalization times \(|\widehat g|^2\), and the multiplier from \(\nu\) at the product of the tuple of characters is nonnegative. Termwise absolute values give the assertion. The same expansion for \(K\) gives \(\mathbb E_\nu K^j\ge0\) for every integer \(j\ge0\).

For every \(d\) in the support of \(\nu\), the two mixed terms of \(K\) lie in \([1-\eta,1]\), and its \(B_1\)-self term also lies in this interval, by (3). Thus, there,
\[
 0\le f(d)\le K(d)+1+\eta\le f(d)+3\eta .
\]
Take \(P=16p\). The \(p\)-th term of the binomial expansion and nonnegativity of the other moments give
\[
 \|K+1+\eta\|_{L^P(\nu)}
 \ge \left(\binom{P}{p}4^{-p}\right)^{1/P}
 \ge 4^{1/16}.
\]
Consequently \(\|f\|_{L^P(\nu)}\ge 1.08\).

### Sifting and smoothing

Let \(D=\{d:f(d)\ge1.04\}\). The \(f^P\)-weighted \(\nu\)-mass outside \(D\) is at most \((1.04/1.08)^P\le10^{-5}\), by making the fixed \(C_0\) large. Use the smallest admissible even \(p\), so \(p=O(a)\).

Let \(B_1^+\) be the \(1+2\lambda_2\) dilate of the chosen \(B_1\). Draw independent \(z_1,\ldots,z_P\) uniformly in \(B_1^+\). Set
\[
 T_{\mathbf z}=\{x\in C:2x+z_i\in A_1\ \text{for all }i\}.
\]
For \(x,y\in C\), the translates \(A_1-2x,A_1-2y\) lie inside \(B_1^+\). Hence
\[
 \mathbb E_{\mathbf z} 1_{T_{\mathbf z}}(x)1_{T_{\mathbf z}}(y)
  =\left(\beta^2\frac{|B_1|}{|B_1^+|}f(2(y-x))\right)^P.
\]
Write \(t_{\mathbf z}=|T_{\mathbf z}|/|C|\). Averaging over \(x,y\in C\) gives \(\mathbb E_{\mathbf z}t_{\mathbf z}^2\ge(\beta^2/2)^P\). Under weights proportional to \(t_{\mathbf z}^2\), the mean failure of \(2(y-x)\in D\) for uniform \(x,y\in T_{\mathbf z}\) is at most \(10^{-5}\). Discarding \(t_{\mathbf z}<(\beta/\sqrt{2})^P/2\) uses at most one quarter of the total weight. Thus some \(T=T_{\mathbf z}\) has \(t\ge(\beta/\sqrt{2})^P/2\) and failure at most \(2\cdot10^{-5}\). In particular \(\log(1/t)=O(a^2)\).

Apply the translating-bounded-test result on \(C\) to the set \(\{d:2d\in D\}\), with tolerance \(\epsilon=10^{-3}\). It gives \(H\) of rank and widths as in (2) with
\(\Pr_{x,y\in T,\,h\in H}(2(y-x+h)\in D)\ge 0.998\).
Therefore the expected \(f(2(y-x+h))\) is at least \(1.04\cdot0.998>1.03\). For each \(d\) there is the exact formula
\[
 f(d)=\beta^{-1}\mathbb E_{z\in A_1}1_{A_1}(z+d).
\]
Averaging it over \(d=2(y-x+h)\), for fixed \(x,y,z\) the remaining expectation is the density of \(A_1\) in a translate of \(2\cdot H\), divided by \(\beta\). Thus some translate has density at least \(1.03\beta>(1+c)\alpha\). The set \(2\cdot H\) is regular with the same widths on characters precomposed by the inverse automorphism of doubling, so it retains both rank and the required width cost.

## Iteration

Start at \(B=G\), rank zero, with \(\alpha=\delta\). Each nonterminal application increases density by at least \(1+c\), so there are \(O(1+\log(1/\delta))\) increments. During the iteration \(a\le a_0=1+\log(1/\delta)\), the rank is \(O(a_0^9)\), and by (2) the logarithm of the inverse minimum width is \(O(a_0^3)\). Terminal case (1) thus gives \(\log|G|\le O(a_0^{12})\). The argument does not require that adjacent Bohr sets share their actual characters, only that their rank and widths obey these bounds.
