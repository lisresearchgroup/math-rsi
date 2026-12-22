# Entropy and coarse partition constraints for stationary arm shifts

Let \(G=\mathbb F_p^d\), let \(U\) be uniform on \(E=(X,Y)\in G^2\), and put \(Z=X+Y\). Fix a subgroup \(H\) of dimension \(k\). Let \(C=(X+H,Y+H)\), and choose arbitrary finite partitions of the three coordinate roles, with joint label \(L=(\ell_X(X),\ell_Y(Y),\ell_Z(Z))\). Write \(U_C\) for the law of the coset pair under \(U\), and let \(P\) be any law of \(E\). Set
\[
B=D(P\Vert U)-D(P_C\Vert U_C)+H_P(L\mid C).
\]
All logarithms and Shannon entropies use natural units.

There is a kernel of shifts \(V\in H\) such that each shifted coordinate in \((X',Y',Z')=(X+V,Y+V,Z+V)\) has the original marginal conditional on \((C,L)\), and such that each shift leaves the three partition labels unchanged. Among kernels satisfying these conditions, a maximizer of \(H(V\mid E)\) satisfies
\[
H(V\mid E)\ge k/50-B.
\]
The same maximizer simultaneously satisfies, for every nonempty fixed set \(F\subseteq H\),
\[
\Pr(V\in F)\bigl(k/50-\log|F|\bigr)\le B+\log 2.
\]
The estimate is vacuous if the coefficient on the left is nonpositive. If \(P\) is uniform on a set of density \(\delta\) and \(L\) is constant, the sharper bound \(\Pr(V\in F)\le \delta^{-1}|F|e^{-k/50}\) holds.

## Gibbs probabilities from the weighted rank bound

Fix a coset pair and one value of \(L\). Let \(U_0\) be uniform on that coset pair, before restriction to the chosen label. The label fixes three vertex masks. For each base \(e=(x,y)\) let \(D_e\subseteq H\) contain those shifts whose three shifted coordinates belong to the masks. For arbitrary role functions \(f_X,f_Y,f_Z\) put
\[
s_e(v)=f_X(x+v)+f_Y(y+v)+f_Z(x+y+v),\qquad
g_e(v)=\frac{e^{s_e(v)}}{\sum_{u\in D_e}e^{s_e(u)}}\quad(v\in D_e),
\]
and put \(g_e(v)=0\) when \(v\notin D_e\). For each fixed \(v_0\in H\),
\[
\mathbb E_{U_0}g_e(v_0)\le e^{-k/50}.
\tag{1}
\]
To prove this, add independent standard Gumbel variables to the \(x\)-role function at its vertices. For a fixed base the perturbed scores at distinct shifts use distinct \(x\) vertices. If \(T_u\) are independent exponential variables of rate one, a variable \(-\log T_u\) has the standard Gumbel law. The maximum of \(s_e(u)-\log T_u\) occurs at the minimum of the exponential variables \(e^{-s_e(u)}T_u\), whose rates are \(e^{s_e(u)}\). Integrating the first arrival density gives the winning probability \(g_e(v_0)\). Ties have probability zero at each base and thus at all bases jointly.

For a realized noisy role function, apply the masked [weighted unique-maxima bound](../resume_newbridge/ProductRankHoles.md). For \(v_0=0\), the bound applies as written, using half the \(z\)-role function in the two-arm score. For arbitrary \(v_0\), compare shifts via the variable \(u-v_0\), precompose all three role functions by adding \(v_0\), and translate all three masks by \(-v_0\). Eligibility of the designated shift then means the original additive base belongs to these translated masks. In both cases the proportion of unique winners is at most \(4e^{-k/50}\). Averaging over noise proves that bound for the Gibbs probability. To remove 4, take \(m\) copies of the group, coset pair, masks and score, adding the scores over the copies. The Gibbs probability of the fixed tuple \((v_0,\ldots,v_0)\) factors, so \((\mathbb E_{U_0}g_e(v_0))^m\le4e^{-mk/50}\). Taking \(m\)-th roots and sending \(m\) to infinity proves (1).

## Exact marginal constraints

In the fixed cell, let \(P_0=P(\cdot\mid C,L)\), assumed to have positive conditioning probability, and set \(b_0=D(P_0\Vert U_0)\). In particular \(0\in D_e\) for every \(e\) of positive \(P_0\)-probability. Consider kernels on those bases supported in \(D_e\), and let \(\Delta(q)\) be the vector of all shifted vertex marginal probabilities minus the original vertex marginal probabilities. The zero shift is feasible for \(\Delta=0\). For \(t>0\) maximize
\[
H_q(V\mid E)-t\|\Delta(q)\|_2^2.
\]
The domain is a finite compact product of simplexes. The maximizer has positive conditional probability on every allowed direction for bases of positive mass. Indeed, giving a zero allowed atom a small mass \(\varepsilon\) from a positive atom adds an entropy term of order \(\varepsilon\log(1/\varepsilon)\), whereas the smooth penalty changes by \(O(\varepsilon)\). The first-order equations in each probability simplex give exactly a Gibbs kernel of the form above with role potential vector \(f=-2t\Delta(q)\). Consequently
\[
H_q(V\mid E)=-\mathbb E_{P_0}\log g_e(0)-\langle f,\Delta(q)\rangle
=-\mathbb E_{P_0}\log g_e(0)+2t\|\Delta(q)\|_2^2.
\]
Tilting \(U_0\) by \(g_e(0)\) and using nonnegativity of relative entropy gives \(-\mathbb E_{P_0}\log g_e(0)\ge -b_0-\log \mathbb E_{U_0}g_e(0)\ge k/50-b_0\) by (1).

For fixed \(F\), write \(g_e(F)=\sum_{v\in F}g_e(v)\). Couple a Bernoulli variable to the base with success probabilities \(g_e(F)\). Changing the base law from \(U_0\) to \(P_0\) bounds the Bernoulli relative entropy by \(b_0\), by data processing. The first success probability is at most \(|F|e^{-k/50}\), by (1). The second success probability \(\beta_0\) therefore satisfies \(\beta_0(k/50-\log|F|)\le b_0+\log 2\). If \(P_0\) is uniform on an event of \(U_0\)-density \(\delta_0\), then instead \(\beta_0\le \delta_0^{-1}|F|e^{-k/50}\), directly from (1).

As \(t\) goes to infinity, the penalty and the existence of the zero-shift kernel imply \(t\|\Delta(q)\|_2^2\le\log|H|\). The entropy of a penalized optimizer is at least the constrained optimum, since an exact optimizer with zero penalty can be used as a comparison. A compact limit is feasible for the exact constraints and attains the constrained optimum. All the stated bounds pass to that limit. Strict concavity of conditional entropy on this product of simplexes gives uniqueness on the bases of positive mass, so the event bounds apply simultaneously to this optimizer. Applying the result in each cell and averaging gives the claims, since
\[
\mathbb E_{P(C,L)} D(P(\cdot\mid C,L)\Vert U(\cdot\mid C))
=D(P\Vert U)-D(P_C\Vert U_C)+H_P(L\mid C).
\]
For flat \(P\) and constant \(L\), averaging the flat bound uses \(\sum_{c:P(C=c)>0} P(C=c)/\delta_c\le1/\delta\).

## Arm entropy from the common shifted sum

Let \(Q_h,Q_v\) be the laws of the horizontal and vertical arm, and \(Q=(Q_h+Q_v)/2\). Each arm preserves the coset pair and all three partition labels pointwise. Each has the same three conditional coordinate marginals as \(P\), because its coordinates are respectively \((X',Y,Z')\) and \((X,Y',Z')\). Entropy concavity and submodularity give
\[
H(Q)\ge H(P)+\tfrac12 \bigl(H(V\mid E)-H_P(X\mid Z,C,L)\bigr).
\tag{2}
\]
Indeed, conditional on \((C,L)\), the horizontal and vertical arm pairs are in bijection with \((X',Z')\) and \((Y',Z')\) respectively. The sum of their conditional entropies is at least \(H(X',Y',Z'\mid C,L)+H(Z'\mid C,L)\). The shifted triple determines \((E,V)\), by \(V=X'+Y'-Z'\), and conversely. Also \(H(Z'\mid C,L)=H_P(Z\mid C,L)\) and \(H_P(E\mid Z,C,L)=H_P(X\mid Z,C,L)\). Substituting these identities and adding \(H(C,L)\) proves (2). In particular the bound on \(H_P(X\mid Z,C,L)\) by \(k\log p\) halves the worst-case coefficient from bounding the preimages of a single arm.

For corner-free \(A\) with \(P(A)=1\), at least one arm lies outside \(A\) on every nonzero shift, so \(Q(A^c)\ge\Pr(V\ne0)/2\). If \(A\) is a union of exact joint label cells, a nonzero shift preserving all labels would have both arms in \(A\). Thus in this case \(H(V\mid E)=0\) and \(B\ge k/50\). This gives a necessary information cost for exact representations by three coarse vertex partitions.

## Averaging across subgroups

For constant \(L\) and \(1\le k\le d\), choose an independent uniform \(k\)-dimensional subgroup \(J\), then use its kernel above. The averaged shift kernel preserves the three unconditioned marginals. Put \(a=D(P\Vert U)\) and \(\beta=\Pr(V=0)\). For flat \(P\), \(\beta\le e^{a-k/50}\). For any nonzero fixed \(v\), its probability conditional on any base is at most \((p^k-1)/(p^d-1)\), the probability that \(J\) contains it. More quantitatively,
\[
H(V\mid E)\ge (1-\beta)\log\frac{p^d-1}{p^k-1}+\max(0,k/50-a).
\]
In fact \(H(J\mid E)-H(J\mid V,E)\) is at least the first term by the number of possible \(J\) containing a nonzero \(V\), and the chain rule adds \(H(V\mid E,J)\). For flat \(P\) with \(k\ge50(a+\log d)\), this yields a stationary shift kernel of shift entropy at least \(\log|G|-O((a+\log d+1)\log p)\), provided such \(k\le d\) exists and is chosen to be the ceiling of the threshold.

## Limitation of the entropy criterion

Even good lower entropy and upper atom bounds for the shift do not alone imply small entropy loss for the arms. For an explicit family take \(G=\mathbb F_3^d\), \(D=\{0,1\}^d\) and \(A=\{(x,y):x-y\in D\}\), with \(P\) uniform on \(A\). The set \(D\) contains no nonconstant three-term progression, since any nonconstant coordinate's three entries exhaust \(\mathbb F_3\). Thus \(A\) is corner-free. Under \(P\), \(Y\) is uniform and independent of \(B_0=X-Y\), which is uniform on \(D\). Choose the coordinates of \(V\) conditionally independently, putting \(V_i=-(B_0)_i\) with probability \(29/32\), and choosing \(V_i\) uniform in \(\mathbb F_3\) with probability \(3/32\). Then \(V\) and \(B_0\) together are independent of \(Y\), so \(X'=Y+B_0+V\), \(Y'=Y+V\), and \(Z'=2Y+B_0+V\) all have uniform marginals, just as the original roles do.

For each base the shift distribution has maximal atom \((15/16)^d\le e^{-d/16}\), and \(H(V\mid E)\ge (d/16)\log 32>d/50\). In particular \(Q(A^c)\ge(1-(15/16)^d)/2\). On the horizontal arm the difference of coordinates has independent one-coordinate law \(\mu_h=(15/16,1/32,1/32)\), and on the vertical arm its law is the product of \(\mu_v=(31/64,1/32,31/64)\). In both orientations the unchanged coordinate is uniform independently of the difference. Hence
\[
H(Q)\le\log|G|+\tfrac d2(H(\mu_h)+H(\mu_v))+\log2.
\]
Using \(h_2(r)\le r\log(e/r)\) for binary entropy gives \(H(\mu_h)\le (1+5\log 2)/16\) and \(H(\mu_v)\le\log2+(1+5\log2)/32\). Since \(\log2\ge1/2\), their mean is at most \(\log 2-11/128\). Thus \(H(Q)\le H(P)-11d/128+\log2\), an entropy loss of order \(D(P\Vert U)=d\log(3/2)\). The uniform shift itself is stationary and entropy maximizing for this family, and its arms are uniform. The example concerns what follows from the numerical bounds alone. It leaves open an arm entropy bound using the full optimality conditions for the Gibbs kernel.

The certified implications do not give a density reduction for arbitrary corner-free sets. The gap from (2), combined with the earlier mixture argument, is still exponential in the known entropy loss unless the shifted kernel has conditional entropy much closer to the slice entropy.
