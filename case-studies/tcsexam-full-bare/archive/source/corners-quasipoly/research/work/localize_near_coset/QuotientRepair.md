# Cayley repair on a dominant sum coset via quotient balancing

Let \(G\) be finite abelian and \(H\le G\). Write \(Q=G/H\), let \(U\) be uniform on the additive plane \(x+y=z\), and let \(S\) be a positive product law on that plane. The first two density marginals are in \([1-\epsilon,1+\epsilon]\) relative to uniform. Let \(C\) be one \(H\)-coset with \(S_Z(C)=1-\tau>0\), and suppose the conditional law \(S_Z(\cdot\mid C)\), translated to \(H\), has Fourier gap \(d>0\). Use \(d=1\) if \(H=0\).

There is a positive product law \(V\) on the additive plane of \(Q\) with the same three quotient marginals as \(S\), maximizing entropy under these constraints. Let \(v_j=V(\bar X=j, \bar Z=\bar C)\). Suppose that for some \(0<b\le1\),
\[
 v_j\ge b\,V_{\bar X}(j),\qquad
 v_j\ge b\,V_{\bar Y}(\bar C-j)\qquad(j\in Q).
\tag{1}
\]
Put \(\xi=2\epsilon/(1-\epsilon)\), \(p=bd\) and assume \(\xi\le p/64\).

Let \(R\) be the Cayley law on the full group with third marginal \(S_Z\), namely choose \(Z\sim S_Z\) and then \(X\) uniform independently of \(Z\). For any companion law \(M\) with the same three marginals as \(S\), and any \(a>0\), there is a product cut \(T\subseteq\{Z\in C\}\) such that
\[
 S(T^c),M(T^c)\le\tau+\frac{102400\xi}{a p^2},
 \qquad
 \frac{S}{R}\bigg|_T\le
 \frac{1+\epsilon}{1-\tau}
 \exp\bigl(a+1024\xi^2/p^2\bigr).
\tag{2}
\]
The coefficient in the mass bound can be decreased. The estimates do not require pointwise lower bounds on the X and Y marginals conditional on an individual matched coset pair of \(S\). Nor do they require Fourier bounds for its X-coset-specific sum laws. They use the internal gap of the *aggregate* third conditional marginal.

## Quotient comparator

The entropy maximizer \(V\) exists by compactness. It is positive because the quotient law of \(S\) is positive and feasible: mixing in an arbitrarily small positive feasible law strictly improves entropy at any missing atom. The tangent space to the constraints has orthogonal complement equal to the sums of three single-role functions, so differentiating entropy gives a product factorization for \(V\).

Define \(P\) by sampling a quotient triple \((j,k,l)\) from \(V\), sampling \(z\) from \(S_Z(\cdot\mid\bar Z=l)\), then choosing \(x\) uniformly in \(j\) and setting \(y=z-x\) in \(k\). It is itself a positive product law. It has exactly the full third marginal \(S_Z\) and the first two quotient marginals of \(S\), with uniform first or second role inside each coset. Consequently \(|S_i/P_i-1|\le\xi\) for \(i=X,Y\). In the dominant coset \(C\),
\[
 P/R=|Q|v_{\bar x}/(1-\tau)\le(1+\epsilon)/(1-\tau).
\tag{3}
\]

## Internal coarea with quotient gauges

Define \(g=\log(S/P)-D(S\Vert P)\), so \(\mathbb E_Sg=0\) and \(\mathbb E_P e^g=e^{-D(S\Vert P)}\le1\). Using the product factorizations, write
\[
 g=u_X(x)+u_Y(y)+A(\bar x)+B(\bar y)+L(z),
\]
where \(u_X,u_Y\) are centered under uniform measure within each of their cosets. The remaining score is a sum of three functions whose marginals agree for \(S,P\). Thus, for \(A_1=\|u_X\|_{L^1(P_X)}+\|u_Y\|_{L^1(P_Y)}\),
\[
 |\mathbb E_Pg|\le\xi A_1.
\tag{4}
\]
Conditioning under \(P\) on \((\bar X,\bar Y,Z)\), the conditional means of both \(u\)'s vanish. Hence the remainder has \(L^1(P)\) norm at most \(\|g\|_1\) and \(\|u_X+u_Y\|_1\le2\|g\|_1\). On \(\{\bar X=j,Z\in C\}\) both matched roles are uniform under \(P\) and their connecting sum law is the same \(S_Z(\cdot\mid C)\) for every \(j\). The bipartite coarea inequality with gap \(d\) bounds the conditional norm of \(u_X+u_Y\) below by \(d/2\) times the sum of its two conditional norms. Summing with weights \(v_j\), (1) gives
\[
 A_1\le\frac{4}{p}\|g\|_1.
\]
Using (4), \(\mathbb E_Pg_+\ge pA_1/16\). Therefore
\[
 1\ge \mathbb E_Pe^g\ge 1-\xi A_1+p^2A_1^2/512.
\]
In particular \(A_1\le512\xi/p^2\), \(D(S\Vert P)\le1024\xi^2/p^2\), and
\(\|g\|_1\le 2\sqrt{2\xi A_1}+\xi A_1\le72\xi/p\).

## Product trim on the dominant coset

On \(C\) the remainder is \(K(\bar x)+L(z)\), where \(K(j)=A(j)+B(\bar C-j)\). Under \(P\) conditional on \(C\), \(\bar X,Z\) are independent. Recenter \(L\) to have zero conditional mean, changing \(K\) by the opposite constant. The conditional mean inequalities then give
\[
 \mathbb E_P 1_C|K|\le\|g\|_1,
 \qquad \mathbb E_P 1_C|L|\le2\|g\|_1 .
\]
Condition (1) converts the first bound to \(\|K\|_{L^1(P_X)}\le\|g\|_1/b\). In each of the first two roles changing \(P_i\) to \(S_i=M_i\) increases these norms by at most \(1+\xi\), and the third marginal is unchanged. Cut to \(Z\in C\) and impose the four bounds \(|u_X|,|u_Y|,|K|,|L|\le a/4\). This is a product cut. Markov's inequality and the bounds on \(\|g\|_1,A_1\) prove the first assertion of (2), using \(d\le1\) and hence \(pb\ge p^2\). On the cut \(g\le a\). Combining the entropy bound with (3) gives the second assertion.

The same proof works when some exact support zeros are allowed and all pertinent factorizations and logarithms are finite on a common support. For general closure laws an approximation must retain (1) with slack. In particular (1) follows from the crude condition \(\tau\le(1-b)(1-\epsilon)/|Q|\), since the entire off-coset mass is \(\tau\). This crude sufficient condition is much stronger than the relative leakage obtained from spectral conditioning at large quotient index. The next obligation is removing the per-quotient-row condition or acquiring it at compatible cost.
