# An absolute return-radius floor from ordered fiber peeling

Let \(G=\mathbb F_2^d\), \(n=|G|\), and let \(X_s\subseteq G\) be any fibers indexed by \(s\in C\subseteq G\). Assume \(|X_s|\ge\alpha n\) and \(|C|\ge\beta n\), with \(\alpha,\beta>0\). For \(s,t\in C\) set
\[
 T(s,t)=\frac{\#\{(x,u)\in X_s^2:s+x+u=t\}}{|X_s|^2}.
\]
There is \(k=O(1+\log(1/\alpha)+\log(1/\beta))\) such that if \(d\ge k\), some \(C'\subseteq C\) of size at least \(|C|/2\) satisfies
\[
 \sum_{t\in C'\setminus\{s\}}T(s,t)>\kappa\quad(s\in C'),\qquad
 \kappa=\frac{\alpha}{32\cdot2^{2k}}.
\tag{1}
\]
In particular the off-diagonal restriction to \(C'\) has spectral radius at least \(\kappa\). This statement is valid for arbitrary fibers.

## Peeling and a common subgroup

Suppose that successively deleting a color with off-diagonal row sum at most \(\kappa\) to remaining colors deletes at least half the colors. Let \(C_0\) be the first \(\lceil|C|/2\rceil\) deleted colors. For each \(s\in C_0\), the number of ordered \((x,u)\in X_s^2\) with \(x\ne u\) and \(s+x+u\) later than \(s\) in the deletion order of \(C_0\) is at most \(\kappa n^2\).

Write \(h=2^k\). For a uniform random \(k\)-dimensional subgroup \(H\), let \(D_s(H)\) count these pairs with \(x+u\in H\), normalized by \(nh\). Each fixed nonzero difference lies in \(H\) with probability \((h-1)/(n-1)\), so \(\mathbb E_H D_s(H)\le2\kappa\). Some single \(H\) has at least \(3|C_0|/4\) good colors with \(D_s(H)\le8\kappa\). For a good color, this number is the average over \(H\)-cosets \(B\) of the eligible pair count in \(X_s\cap B\), divided by \(h^2\).

At least \(\alpha/2\) of the first-coordinate cosets contain at least \(\alpha h/2\) points of \(X_s\), because their average density is at least \(\alpha\). If each such coset contained an eligible pair, \(D_s(H)\ge\alpha/(2h^2)>8\kappa\). Thus there is a coset \(B_s\) with \(|X_s\cap B_s|\ge\alpha h/2\) and no eligible pair.

A color coset \(J\) of \(H\) contains at least \(3\beta h/8\) good colors. Identify \(J\) with \(\mathbb F_2^k\). Squarefree monomials of degree at most \(\lfloor3k/4\rfloor\) have function-space dimension at least \(h(1-e^{-k/8})\), by the binomial tail bound. For large enough \(k\) in terms of \(1+\log(1/\beta)\), this exceeds the number of positions outside the good colors in \(J\). There exists a nonzero such polynomial function \(f\) supported on the good colors in \(J\).

## Earliest-support rank contradiction

Let \(s\) be the first color in the deletion order with \(f(s)\ne0\). The matrix \(f(s+x+u)\) on \(X_s\cap B_s\) has diagonal \(f(s)\) and all off-diagonal entries zero. Indeed \(s+x+u\ne s\) off the diagonal. If it is outside \(C_0\) or earlier than \(s\), \(f\) vanishes on it. A later color would make this an eligible pair in \(B_s\). Thus the rank is at least \(\alpha h/2\).

In coordinates of the common coset \(B_s\), the matrix entries have total degree at most \(\lfloor3k/4\rfloor\) in the two coordinate blocks. Each monomial uses degree at most \(\lfloor3k/8\rfloor\) in some block. Group by that block and its monomial. The rank is at most \(2\sum_{j\le3k/8}\binom kj\le2h e^{-k/32}\), below \(\alpha h/2\) for \(k\ge C(1+\log(1/\alpha)+\log(1/\beta))\). Consequently peeling stops with at least half the colors, proving (1).

## Corner-free trade consequence

For sum fibers of a corner-free set, omit \(T(s,s)\) and take a maximal-radius irreducible block inside \(C'\). The log-radius is at least \(\log\kappa=-O(1+\log(1/\alpha)+\log(1/\beta))\). The [Perron stationary trade](../accel_root/StationaryTrades.md) gives two laws \(P,Q\) with identical first, second and sum marginals. The old law \(P\) is supported in the corner-free set and \(Q\) is entirely outside it, because every accepted transition switches two distinct points. That proof remains valid with self-transitions removed. Its conditional entropy estimate gives
\[
 H(P)\ge 2\log(\alpha n)+\tfrac32\log\kappa .
\]
Thus an exact outside law shares the marginals of a law on \(A\) of deficit \(O(1+\log(1/\alpha)+\log(1/\beta))\). For an arbitrary input of density \(\delta\), select fibers with size at least \((\delta/2)n\). At least \((\delta/2)n\) such fibers exist, so one can take both \(\alpha,\beta=\delta/2\).

The output is an exact support-changing trade. Its absolute return-radius floor is polynomial in the fiber and color densities, below the relative scale needed for the previously proposed constant or inverse-polynomial log entropy advantage of the switching law itself.

## A bounded circulation and domination by the original law

The proof shows that in every ordering of \(C\), at least half the colors have \(T\)-mass greater than \(\kappa\) to later colors. Otherwise select \(\lceil |C|/2\rceil\) low-forward colors with their inherited order, and apply the same polynomial contradiction on that subset.

Let \(A_C\) be the set of points in the selected fibers. Set \(c(s,t)=|X_s|T(s,t)/|A_C|\) for \(s\ne t\). These capacities have sum at most one. Their forward sum in any order exceeds \(\alpha\kappa/2\), since \(|A_C|\le n|C|\). Repeatedly subtract the minimum edge weight along a directed cycle. Each step saturates an edge and the finite procedure leaves an acyclic residual. The removed flow \(w\) is a circulation dominated by \(c\). A reverse topological order of the residual has no positive forward residual edge. Thus
\[
 \tau=\sum_{s,t}w(s,t)\ge\alpha\kappa/2.
\tag{2}
\]

Normalize the flow by \(\tau\). For each edge sample an ordered pair \((x,u)\in X_s^2\) realizing \(t=s+x+u\) uniformly. Define \(P\) as the law of \((x,s+x)\) and \(Q\) as the law of \((x,s+u)\). The first marginals agree by construction, the second by pair symmetry, and the sum marginals by circulation. With corner-free binary input, all of \(Q\) lies outside \(A\). For any base point in fiber \(s\), the probability of a specified partner \(u\in X_s\) is at most \(1/(\tau|A_C||X_s|)\). Summing over partners for a base point, or over source colors for an output point, gives
\[
 P(p)\le\frac1{\tau|A_C|},\qquad Q(q)\le\frac1{\tau\alpha|A_C|}.
\tag{3}
\]
An output point and a source color determine the ordered pair. This gives exact marginals and domination bounds directly without a Perron eigenvector.

For \(A\) at density \(\delta\), use \(\alpha=\beta=\delta/2\) and all heavy fibers. Then \(|A_C|\ge|A|/2\). Let \(P_0\) be uniform on \(A\) and \(\epsilon=\tau\alpha|A_C|/(2|A|)\). The probability \(R=P_0-\epsilon P+\epsilon Q\) has exactly the marginals of \(P_0\) and lies outside \(A\) with mass \(\epsilon\ge\delta^{O(1)}\). Its atoms on \(A\) are at most \(1/|A|\). Its atoms outside \(A\) are at most \(1/(2|A|)\) by (3). Consequently \(H(R)-H(P_0)\ge\epsilon\log2\). The trade also applies inside any prescribed subset \(B\subseteq A\) of sufficient density by taking its fibers.

For a nonuniform law \(M\) on \(A\) of entropy deficit \(E\), retain points with \(\exp[-B]/n^2\le M(p)\le\exp[B]/n^2\) for \(B=C(1+E)\). The lower tail discards at most \(e^{-B}\) and the upper tail at most \((E+\log2)/B\) by the event entropy bound. This subset has density \(\exp[-O(1+E)]\). Applying (2) and (3) gives \(P\le\exp[O(1+E)]M\) and an exactly matched outside \(Q\) capped by \(\exp[O(1+E)]/n^2\), provided \(d\ge C'(1+E)\). A polynomially small fraction of a given law can therefore be replaced by holes while preserving its marginals exactly. The trade's output lies outside \(A\), so this construction by itself does not improve a law supported on \(A\).
