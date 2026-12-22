# A positive graph transfer on a repaired Cayley reference

The [low-information first comparison](../relative_first/OnePairEntropy.md) and [positive adaptive conversion](../moment_rework/PositiveAdaptiveConversion.md) together allow use of the independent pair of a repaired Cayley law. This replaces the positive block envelope in the earlier conditional caller. The sparse Cayley pair can be an adjacent pair instead of the cross pair.

## Retained law

Start with the [two-flat-marginal repair](../next_joint/CayleyRepair.md) for an exact-marginal factor optimum \(S,M,F_\theta\) on the original additive roles \(X_0,Y_0,Z_0=X_0+Y_0\). Use its near-flatness and spectral hypotheses with small enough absolute errors. Its reference \(R\) is obtained by choosing \(X_0\) uniform and \(Z_0\) independently with law \(S_{Z_0}\), then setting \(Y_0=Z_0-X_0\). In particular both pairs involving \(Z_0\) are independent. Take \(X_0,Z_0\) as the cross pair and \(Y_0\) as the common neighbor. The adjacent \(X_0Y_0\) pair is the possibly sparse Cayley kernel \(t(x_0+y_0)\), where \(t=nS_{Z_0}\).

Put \(L=-\log\delta\), \(\eta=10^{-6}\), and \(\sigma=10^{-3}\). The repair gives a product event of \(M\)-mass at least \(1-\eta/4\) where \(S\le (1+\sigma/8)R\), using a small fixed log threshold and sufficiently small near-flatness error. The relative \(L^2\) bound allows clipping \(dM/dS\) above \(O(\delta^{-2})\) with loss at most \(\eta/4\). The \(Z_0\) marginal upper tail \(t>e^J\), \(J=O((1+L)/\theta)\), has \(M\)-mass at most \(\eta/4\) by equal marginals, \(D(S\|U)\le L/\theta\), and the binary entropy bound. Include \(t\le e^J\) in the product event, denoted \(T\).

The retained law is dominated by \(KR\), \(K=O(\delta^{-2})\), and its marginals are dominated by \(1+\epsilon\) times the \(R\)-marginals, with \(\epsilon\le\eta/4\). Divide the retained law by \(1+\epsilon\) to obtain \(P\), of mass at least \(1-\eta\), with all marginal integrals at most one against the \(R\)-marginals. Both adjacent pair kernels are bounded by \(A_0=Ke^J\). In particular the raw codegree on the \(P\)-cross support is at most \(A_0^2/n\), since the support is corner-free and the one common neighbor role \(Y_0\) is uniform. Assume \(\log n\ge C(1+L)/\theta\) so this is at most \(1/100\).

## Positive tests and output

The usual good-row construction gives a witness set \(W\) of \(P\)-cross mass exceeding \(1/2\), with normalized centered cross-codegree at most \(-1/2\). The cross independence and \(P\le KR\) imply product mass at least \(1/(2K)\). Thus the independent centered \(k\)-th moment is at least \(4^{-k}\), for the least even \(k\ge4\) with \(2^k\ge2K\). The independent power and Cauchy–Schwarz argument in the low-information comparison gives one adjacent self-codegree with uncentered \(p=8k\) moment at least \(2^k\).

For this adjacent pair write \(s\) for its \(R\)-density and \(h=(1+s)/2\). The normalized retained rows are bounded by \((200K/99)h\). The \(h\) self-codegree is \((3+K_s)/4\), where \(K_s\) is the \(s\) self-codegree, by the exact row integrals. The \(2p\)-th moment of \(K_s\) is at most \(2\) if \(t(K_{r,r},s)\le2\) for \(r\ge2p\), by separate monotonicity in the two orders of normalized complete bipartite moments. The same bound for the \(h\) self-codegree follows from Jensen. This gives the same upper \(2p\)-th moment bound and independent witness probability \(\exp[-O((1+L)^2)]\) as in the cap-free comparison. No optional signed moment is needed.

The positive adaptive conversion applies to the resulting witness with retained absolute cap \(A_0\). One upper \(K_{r,r}\) moment, of value at most \(2\), for the Cayley kernel suffices when \(r\ge C'((1+L)^3+(1+L)/\theta)\). The other adjacent pair is independent. The same biclique bound gives reference upper factor \(1+\sigma/8\) on all output rectangles, by the complete-bipartite rectangle bound. The extracted rectangle has product mass \(m\ge\tau\), with \(\log(1/\tau)=O((1+L)^3)\), and \(P\)-mass greater than \((1+\sigma)m\).

Test the rectangle together with the product event \(T\) in the original optimizer. For that product cut \(E\), \(M(E)>(1+\sigma)m\) and \(S(E)\le(1+\sigma/8)^2 m\). Hence \(M(E)\le S(E)^{1-\theta}\) is contradicted when \(\theta\log(1/\tau)\le\sigma/4\). One can use \(\theta\) a small absolute constant times \((1+L)^{-3}\).

The acquisition premise comprises the two flat marginals, the repair gap, and the positive high biclique test on the one Cayley kernel of the same repaired optimum.
