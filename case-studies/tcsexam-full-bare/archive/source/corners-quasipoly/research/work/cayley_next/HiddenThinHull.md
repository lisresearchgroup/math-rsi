# An upper-spread true optimum with three high-information pairs

This is an obstruction for acquiring the first comparison from product optimality and binary coset upper spread alone. The input set has corners. Write \(F_\theta(A)\) for the exact-marginal potential of [WeightedLocality.md](../WeightedLocality.md). Let \(a\) tend to infinity, take \(\theta=c_0a^{-3}\) for any fixed \(c_0>0\), and fix an arbitrary polynomial codimension budget \(k(a)\). On binary groups of sufficiently high dimension there are sets \(A\) with log deficit \(a+o(1)\) such that, for every actual maximizing reference \(S\) and the corresponding tilt \(M\), all three quantities
\[
 D(M_{ij}\|S_i\otimes S_j)
\]
are \(\Omega(a/\theta)\). Every coset of codimension at most \(k(a)\) in every marginal \(S_i\) has normalized mass \(1+O(e^{-c a/\theta})\) **as an upper bound**, for an absolute \(c>0\). The marginals also put nearly full mass on exponentially thin ambient sets.

## The hot arithmetic hull and uniform cold concentration

For fixed \(a,\theta,k(a)\), let \(G=\mathbb F_2^n\) and \(N=|G|\) tend to infinity. Put \(d=e^{-a}\), \(b=e^{-a/(6\theta)}\). Independently retain each element in each of three masks \(T_1,T_2,T_3\) with probability \(b\). Put \(H=\{(x,y):x\in T_1,\ y\in T_2,\ x+y\in T_3\}\). There are masks with the following estimates, in which errors \(o_N(1)\) may be arbitrarily small for the fixed parameters.

- Each mask has density \(b+o_N(1)\). Inside every compatible square cell on a subspace of codimension at most \(k(a)\), \(H\) has relative density \(b^3+o_N(1)\), uniformly in the cell. Each single-role marginal of uniform \(H\) is pointwise \((1+o_N(1))\) times uniform on its respective mask.
- Let \(A\) contain all of \(H\), and independently retain each point outside \(H\) with probability \(d\). For a suitable cold realization, in every such cell, with its own uniform pair law \(U_B\), every normalized factorized density \(f\) satisfies
\[
 \mathbb E_{U_B}1_{A\setminus H} f^{1-\theta}
 \le(d+o_N(1))\mathbb E_{U_B}1_{H^c} f^{1-\theta}+o_N(1)
\tag{1}
\]
with both errors uniform in the density and the cell. It also holds for the factor closure. The density of \(A\) tends to \(b^3+(1-b^3)d\).

For the first estimate, the expected relative hot density in any cell is \(b^3\). Changing one mask bit changes the count by at most the side length of that cell. Bounded differences over the \(3N\) bits gives probability \(\exp(-N^{c_1})\) of an absolute error larger than \(N^{-1/10}\), for some absolute \(c_1>0\) and large \(N\) at fixed \(k(a)\). The number of subspaces and compatible cells considered is at most \(N^{O(k(a)+1)}\). For the marginal statement, fixing one coordinate makes the other two roles related by a bijection. The \(N\) corresponding products of independent mask bits are independent Bernoulli variables of mean \(b^2\). Concentration and a union bound over \(3N\) vertices gives a pointwise \(b^2+o_N(1)\) degree on each mask.

For (1), the strict upper level sets of products of three positive role functions have at most \(\exp[O(N\log N)]\) possible shapes in each cell. Indeed they are sign patterns of at most \(N^2\) affine hyperplanes in the \(3N+1\) log-factor and cutoff parameters, and the number of chambers is at most \(\sum_{j\le3N+1}\binom{N^2}j\). This count follows by inserting the hyperplanes one at a time and using the analogous chamber count on the inserted hyperplane for the regions which split. A point on a hyperplane is treated by shifting the strict threshold a little. Zero weights follow by approximation at each level. Intersect the level sets with \(H^c\). On sets of cardinality at least \(N^{3/2}\), the empirical cold selection density is at most \(d+N^{-1/10}\), by a union bound using bounded summands and all cell and shape counts. In layer cake, the union of all small cold level sets has cardinality at most \(N^{3/2}\), since the levels are nested. Hölder bounds its contribution by \((N^{3/2}/|B|)^\theta=o_N(1)\). This proves (1). Applying concentration to the full cold set also provides the density lower bound.

## Every genuine optimum concentrates on the hot hull

Write \(\alpha=U(H)=b^3+o_N(1)\), \(\alpha_B=U_B(H)\), \(u=d+o_N(1)\) for the uniform coefficient in (1), and \(\varepsilon_N\) for its additive error. The conditional uniform reference on the hot hull is factorized, hence the ambient optimum \(F\ge\alpha^\theta\). For any local factor law of hot mass \(m_B\), Hölder and (1) give
\[
 F_\theta(A\mid B)
 \le \alpha_B^\theta m_B^{1-\theta}
      +u(1-\alpha_B)^\theta(1-m_B)^{1-\theta}
      +\varepsilon_N
 \le[\alpha_B+(1-\alpha_B)u^{1/\theta}]^\theta+\varepsilon_N .
\tag{2}
\]
Here \(F_\theta(A\mid B)\) means the potential value of the given local candidate, or its supremum for the last bound. The two-term maximum follows by Hölder, with equality when the two mass probabilities are proportional to the \(1/\theta\)-th powers of the coefficients. Since \(d^{1/\theta}/b^3=e^{-a/(2\theta)}\), uniformly in the small-codimension cells,
\[
 F_B/F\le 1+O(\theta e^{-a/(2\theta)})
\tag{3}
\]
once \(N\) is sufficiently large for the fixed parameters.

More precisely let \(m=S(H)\), \(v=(1-\alpha)u^{1/\theta}/\alpha\), and let \(g\) denote the normalized density of \(S\) conditioned on \(H\) against \(U_H\), when \(m>0\). Here \(v\sim e^{-a/(2\theta)}\) with \(N\) sufficiently large at fixed parameters and then \(a\) growing. Since \(F\ge \alpha^\theta\), the unsharpened ambient version of (2) first gives \(m>1/2\). Set \(s=1-m\); the estimate \((1-s)^{1-\theta}\le1-(1-\theta)s\) gives
\[
 (1-\theta)s \le v^\theta s^{1-\theta}+\varepsilon_N/\alpha^\theta .
\]
Take \(N\) large enough that the error is at most \(\theta v\). If \(s\ge v\), then \(s\le v(1-2\theta)^{-1/\theta}=O(v)\). The same is true for \(s<v\). Also the hot term in (2) can be improved by inserting the factor \(\mathbb E_{U_H}g^{1-\theta}\). Comparing the resulting bound to \(F\ge\alpha^\theta\) and using the displayed envelope, \(1-\mathbb E g^{1-\theta}=O(\theta v)\). Hölder gives \(\mathbb E g^{1-\theta}\le(\mathbb E\sqrt g)^{2\theta}\), so \(\mathbb E\sqrt g\ge1-O(v)\). Cauchy–Schwarz applied to \((\sqrt g-1)(\sqrt g+1)\) shows \(\|S-U_H\|_{\rm TV}=O(\sqrt v)\). This is \(o(b)\). In addition (1) and \(F\ge\alpha^\theta\) give \(M(H)\ge1-O(d/\alpha^\theta)=1-o(1)\).

## Three information obstructions and the coset test

For each pair \(i,j\), take its hot-omitted-role constraint \(W_{ij}\), namely that the determined third coordinate lies in \(T_\ell\). Its \(M_{ij}\)-probability tends to one. The product of the \(U_H\) marginals on \(i,j\) gives it probability \((1+o_N(1))b\), by the degree estimates and \(\alpha=b^3+o_N(1)\). Each actual \(S_i\) is \(O(\sqrt v)\) away in total variation from its \(U_H\) marginal. Thus \((S_i\otimes S_j)(W_{ij})\le 2b\) for large \(a\) and \(N\). Binary data processing gives
\[
 D(M_{ij}\|S_i\otimes S_j)
 \ge M_{ij}(W_{ij})\log(1/(2b))-\log2
 =\Omega(a/\theta).
\]
Exact marginal equality \(M_i=S_i\) holds by stationarity. For any codimension-\(\ell\) marginal coset \(J\) with \(\ell\le k(a)\), the one-role localization of [WeightedLocality.md](../WeightedLocality.md) gives some compatible \(B\) with \(F_B/F\ge[2^\ell S_i(J)]^\theta\). Hence (3) yields \(2^\ell S_i(J)\le1+O(e^{-a/(2\theta)})\).

This rules out obtaining the minimum of the three low-information tests from exact optimality and arbitrarily deep polynomial-codimension upper spread. The construction may be required to contain corners without affecting any estimates. For a fixed nonzero step the ambient plane splits into disjoint four-point squares. Conditional on the masks, a prescribed corner in each square is occupied with probability at least \(d^3\), independently across squares. This holds even if some vertices are already hot. A first-pair acquisition argument using corner-freeness is outside this obstruction.
