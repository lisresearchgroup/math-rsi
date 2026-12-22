# Nearly uniform marginals by a small tag lift

For a finite abelian group \(G\) of size \(n\), a corner-free \(A\subseteq G^2\) of density \(\delta>0\), and \(0<\epsilon<1/2\), there is a corner-free \(A'\subseteq(G\times K)^2\), with \(K=(\mathbb Z/3\mathbb Z)^r\), satisfying
\[
 \log |K|=O(1+\log(1/\delta)+\log(1/\epsilon)+\log(2+\log n)),
 \qquad |A'|/|G\times K|^2=\delta(2/3)^r.
\]
The uniform law on \(A'\) has density between \(1-\epsilon\) and \(1+\epsilon\) relative to ambient uniform measure in each of the first, second and sum roles, pointwise.

Use \(D=\{0,1\}^r\subset K\), which is progression-free. Its difference lift \(C=\{(u,v):u-v\in D\}\) is corner-free and each fiber in any of the three roles has exactly \(m=2^r\) points. This follows from the invertibility of doubling for the sum fibers. Independently for each \(e=(u,v)\in C\), choose \(a_e,b_e\) independent uniform in \(G\) and place the translate \(A+(a_e,b_e)\) at tag pair \(e\). The \(C\) copies are disjoint. A corner with nonzero tag step would project to a corner in \(C\), and one with zero tag step stays in a single translate of \(A\).

Let \(f_i\) be a marginal density of uniform \(A\) relative to uniform \(G\). Its mean is one and it is bounded by \(1/\delta\). At any fixed original coordinate and tag in role \(i\), the new density is the average of \(m\) independent evaluations of \(f_i\) at uniform random translates of that coordinate. The shifts are \(a_e,b_e,a_e+b_e\) for the respective roles. Hoeffding gives failure probability at most \(2\exp(-2m\epsilon^2\delta^2)\) for a given coordinate and role. Taking \(r\) a sufficiently large constant times \(1+\log(1/\delta)+\log(1/\epsilon)+\log(2+\log n)\) makes \(6n3^r\exp(-2\cdot2^r\epsilon^2\delta^2)<1\). Thus a deterministic choice exists. Integrating the single-coordinate tail instead of using a union bound gives \(L^p\) marginal error at log tag size \(O(1+\log(1/\delta)+\log(1/\epsilon)+\log p)\) for each fixed \(p\ge2\).

A logarithmic threshold of degree \(B\ge1\) for the nearly regular subclass at fixed absolute error tolerance would give the same degree for all finite abelian groups. Set \(a=\log(1/\delta)\) and \(t=\log n\). The new deficit is at most \(C(1+a+\log(2+t))\). If \(t\le K(1+a+\log(2+t))^B\), apply \((u+v)^B\le2^B(u^B+v^B)\) and absorb the logarithmic term into \(t/2\) beyond an absolute threshold.

The tag graph \(C\) is corner-free itself. The graph moment deficit and resulting cut gains can be concentrated in its tag quotient. The quantitative bound within the entire nearly regular class remains open.
