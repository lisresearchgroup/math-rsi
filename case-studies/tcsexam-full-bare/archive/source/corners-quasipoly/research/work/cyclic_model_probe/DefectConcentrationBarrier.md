# Concentrated additive defects limit cyclic detectors

Let \(H\) be a finite abelian group of exponent \(m\), and let \(N\) be coprime to \(m\). Consider any map \(\phi:H\longrightarrow \mathbb Z/N\) and any subgroup \(K\le H\) satisfying the collision detector condition
\[
 \phi(x)=\phi(x')\ \Longrightarrow\ x-x'\in K.
\]
Suppose that some atom of the additive defect \(\phi(x)+\phi(y)-\phi(x+y)\) under independent uniform \(x,y\) has probability at least \(\rho>0\). Then an absolute constant \(C\) gives
\[
 \log[H:K]\le C(1+\log(1/\rho))\log(2m).
\tag{1}
\]
This applies without affine digit assumptions or injectivity. In particular it applies to keeping one exact defect value in an arbitrary source model. The required detector threshold in [DetectableSteps.md](../cyclic_reduction/DetectableSteps.md) is larger than this.

## Extraction of a small-doubling graph subset

Let \(c\) be the given defect atom, put \(f=\phi-c\), write \(n=|H|\), and let \(T\) be the graph of \(f\) in \(H\times\mathbb Z/N\). Since the defect of \(f\) vanishes with probability at least \(\rho\), at least \(\rho n^2\) ordered pairs from \(T\) have sum in \(T\). Apply the [trial's dense graph extraction](../critical_cap/CompatibleRoleCap.md#dense-graph-extraction) to the graph of these edges on two copies of \(T\). The proof works in any abelian group by using the alternating sum of the three edge labels on open paths, as checked in [score_model_review.md](../../reviews/score_model_review.md#graph-extraction-and-growth). It returns \(U,V\subset T\) of size at least \(\rho n/4\) each with \(|U+V|\le C_0\rho^{-5}n\).

Set \(D=U-U\). The [minimum-expansion proof](../critical_cap/RelativeBogolyubov.md#iterated-sums) with base \(V\) and additive set \(U\) gives \(|2U|\le |U+V|^2/|V|\). Therefore \(|2U|\le L|U|\) with \(L=(C/\rho)^C\). The same proof with base \(U\) gives \(|jU|\le L^j |U|\) for positive \(j\). Fixing a representation of each difference and adding \(u\in U\) to both representing entries gives \(|jU-kU|\,|U|\le |(j+1)U|\,|(k+1)U|\). In particular \(|D|\le L^4|U|\) and \(|2D+U|=|3U-2U|\le L^7|U|\).

Choose a maximal \(X\subset 2D\) for which the translates \(x+U\) are pairwise disjoint. Comparing with \(2D+U\) gives \(|X|\le L^7\); maximality means \(2D\subset X+D\).

## Binary cover for dilations and the detector bound

Here \(k\cdot D\) denotes dilation by \(k\), while \(kD\) denotes a sumset. The last covering implies that for each positive integer \(k\),
\[
 k\cdot D\subset D+Y_k,\qquad
 |Y_k|\le |X|^{\,2\lfloor\log_2 k\rfloor}.
\tag{2}
\]
Use \(Y_1=\{0\}\). For \(k=2t+\varepsilon\), \(\varepsilon\in\{0,1\}\), the inductive cover gives
\(k\cdot D\subset 2\cdot D+2\cdot Y_t+\varepsilon D\). Since \(2\cdot D\subset 2D\subset X+D\), one needs one more \(X\) if \(\varepsilon=0\), and two if \(\varepsilon=1\). This proves (2).

Translation by a fixed \(u_0\in U\) puts \(U-u_0\subset D\). Therefore \(U+m\cdot U\) is contained in a translate of \(2D+Y_m\), of size at most
\[
 |D|\,|X|\,|Y_m|\le L^{O(\log(2m))}|U|.
\]
But \(m\cdot U\) lies in \(\{0\}\times\mathbb Z/N\), and the first coordinate distinguishes all elements of \(U\). Thus \(|U+m\cdot U|=|U||m\cdot U|\). Multiplication by \(m\) in \(\mathbb Z/N\) is invertible, so \(|m\cdot U|\) equals the size of the second projection of \(U\). The detector condition gives \(|m\cdot U|\ge |U|/|K|\ge (\rho/4)[H:K]\). This proves (1).

Selecting a defect value inside a translated preimage of density \(\delta\) cannot yield density larger than its unconditioned atom probability \(\rho\). Hence for any layer of density \(\eta\), the right side of (1) is at most \(C(1+\log(1/\eta))\log(2m)\). This growth cannot meet a proposed model requirement \(\log[H:K]\gg (1+\log(1/\eta))^{52}\log(2m)\). The result is about exact concentrated defects. It does not treat structured filtering that only enforces defect agreement on triples of a retained set, nor models with different lifting conditions.

## An atom under the retained-edge law

The same proof applies to an exact partial additive-role model \(f_X(x)+f_Y(y)=f_Z(x+y)\) on an arbitrary set of edges \(E\subset H^2\) of density \(\rho\), with separate maps \(f_X,f_Y,f_Z\). Use their three graph sets in the dense extraction and use \(|2U|\le |U+V|^2/|V|\) for the first graph subset. The dilation argument gives \(|f_X(U)|\le \exp[O((1+\log(1/\rho))\log(2m))]\), without any detector assumption. The extraction retains at least \(\rho |E|/16\) edges between \(U\) and \(V\). Under the uniform law on \(E\), some value of \(f_X\) therefore has probability at least \(\exp[-O((1+\log(1/\rho))\log(2m))]\). The same holds for the other input role by symmetry. This is a cap obstruction even if collisions are controlled probabilistically rather than placed in an exact subgroup.
