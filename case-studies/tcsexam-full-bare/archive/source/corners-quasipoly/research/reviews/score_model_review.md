# Independent review of the cyclic weighted codegree bound

**Development review.** The stated cyclic lemma follows. I checked the independent integer graph extraction, the finite modeling and reverse implications, the link to the local progression proof, and the entropy and codegree normalization. This is a mathematical review of the scoped lemma and supplies no Lean export for it. It uses only local derivations from this trial and the original Bare task.

## Scores and selected edges

For laws \(P,Q\) and an event \(E\), binary data processing gives \(P(E)\log(1/Q(E))\le D(P\|Q)+\log2\), with the zero-measure case read via absolute continuity. The three test sets have reference probability at most \(e^{-B}\) under \(U,S,U\) respectively. The first and last use the integral of the density, and the middle uses the pointwise upper bound for the density on that event. Take the absolute constant in \(B=C_0(1+J)\) large so each costs at most \(1/100\) of \(M\). An event of mass \(1/20\) then retains at least \(1/50\) in the simultaneous good set, each atom at most \(e^B/n^2\). Passing to a pair of short intervals and one score carry costs only an absolute factor.

Writing the three rounding errors in \([0,1)\) as \(\epsilon_X,\epsilon_Y,\epsilon_Z\), the score divided by \(B\) equals \(j+\epsilon_X+\epsilon_Y-\epsilon_Z\). The moderate-score carry may be restricted to \(j\in\{-2,-1,0,1\}\). On every exact lifted additive triple using this carry, this proves the slightly stronger \(f\ge e^{-3B}\). The integer third-role representatives are in the short sum interval of the chosen box, so reduction modulo \(N>4n\) and the length bound recover the original integer role equation.

## Graph extraction and growth

The pruning and good-partner argument in [CompatibleRoleCap.md](../work/critical_cap/CompatibleRoleCap.md) is unchanged over the integers. For any fixed endpoints \(x,y\), at least \(\rho |U|/16\) good neighbors \(x'\) of \(y\) have at least \(\rho^3|Y|/512\) common neighbors \(y'\) with \(x\). The first and last members of the label triple recover \(y'\) and \(x'\), respectively, and its alternating sum is
\[
 (x+y')-(x'+y')+(x'+y)=x+y.
\]
Label triples for distinct endpoint sums are thus disjoint. Here all role sizes are at most \(n\), the edge count is \(n^2e^{-O(B)}\), and consequently each side has size \(ne^{-O(B)}\) and \(\rho\ge e^{-O(B)}\). The extraction retains \(n^2e^{-O(B)}\) edges and gives \(|X'+Y'|\le ne^{O(B)}\).

The minimum-expansion proof in [RelativeBogolyubov.md](../work/critical_cap/RelativeBogolyubov.md) applies to an arbitrary finite base and arbitrary additive set. Applying it to \(Y'\) and \(X'\) gives \(|2X'|\le |X'+Y'|^2/|Y'|\). The reverse roles give the other bound. For \(D=X'\cup Y'\) this yields \(|D+D|\le K|D|\) with \(K\le e^{O(B)}\). The same minimum-expansion proof gives \(|13D|\le K^{13}|D|\). For any chosen pair \((a_u,b_u)\in12D\times12D\) with \(a_u-b_u=u\), the pairs \((a_u+d,b_u+d)\), \(d\in D\), inject into \(13D\times13D\) as \((u,d)\) varies. The difference recovers \(u\). Thus \(|12D-12D|\le K^{26}|D|\). The lower bound follows by translating \(D\) into that difference set.

## Reverse carry and crossing

Here are all balanced integer errors the model needs.

- Differences of two elements of \(X'\) or of \(Y'\) belong to \(2D-2D\) after adding a fixed element of \(D\) to each side.
- Differences of two elements of \(Z'\), and \(x+y-z\) for \(z\in Z'\), belong to \(2D-2D\) by \(Z'\subseteq2D\).
- Equality of the steps in the two role masks tests \(x_1+y_0-x_0-y_1\), already in \(2D-2D\).

All these errors belong to \(12D-12D\) by adding a fixed element ten times to each side. Choose \(q\) odd and within fixed multiplicative constants of \(|12D-12D|\), with a large lower constant, and sufficiently large prime \(P>\max |12D-12D|_{\mathrm{abs}}\). For each tested nonzero error \(u\), multiplication by uniform nonzero \(\lambda\) makes \([\lambda u]_P\) uniform on the nonzero representatives. For fixed \(k\), the forbidden residue class modulo \(q\) has at most \((P-1)/q+1\) such representatives. The stated union bound therefore works after increasing \(P\) and the lower factor for \(q\). Each retained carry \(j_0\) is exactly zero or one, by the representative bounds and integer edge equality. In any modeled triple, the integer expression of its representatives minus \(j_0P\) is congruent modulo \(P\) to \([\lambda(x+y-z)]_P\) and is zero modulo \(q\). The difference between these representatives is \(kP\) with \(|k|\le3\), well within the avoided range. The same bounded-carry check applies to equal modeled differences and to mask injectivity. Therefore all modeled hull triples and all modeled corner-step equalities lift to exact labeled integer relations.

The lifted step equality reduces modulo \(N\) to equality of the original role differences, because each difference has absolute value less than \(n/2\). A nonzero model step gives two distinct members of one role, and the original coordinates in that role are distinct modulo \(n\). Conversely, an original base and step determine both first-role vertices and both second-role vertices. Each vertex has a unique label within its role. Thus the reverse map from modeled crossings to original base-step pairs is injective.

## Quantitative count and normalization

The modeled edge density is \(e^{-O(B)}\), because the extracted count is \(n^2e^{-O(B)}\) and \(q\) is between \(ne^{-O(B)}\) and \(ne^{O(B)}\). Thus a sufficiently large constant in the original \(\log n\) size gate gives the size gate of [HullHoles.md](../work/next_cyclic/HullHoles.md). Its diagonal argument uses the first term as base, the midpoint sum for the two arm sums, and the first and last coordinates for those arms. It applies to the edge set in any containing hull. The progression-to-crossing map has multiplicity one in odd \(q\) because its step is twice the progression step. The needed progression count follows from the interval-localization proof in [LocalRoth.md](../work/next_cyclic/LocalRoth.md) and the cyclic averaging in HullHoles. In particular the interval embedding in order \(2L+1\) has no wrap for the midpoint equation. For ambient order at least \(L^2\), the excluded low-order shifts cost at most half the shifts and the probability of witnessing one fixed ordered progression is at most \(2L^3/q^2\). A fraction at least half the selected-edge density of diagonals has at least half that density, giving the claimed \(q^3e^{-O((1+B)^{12})}\) count. This review did not need the separate all-group count or the global odd-group supersaturation extension in HullHoles.

By injection and the lower bound on \(q\), there are at least \(n^3e^{-O((1+J)^{12})}\) original crossings with base in the chosen event and with each arm atom at least \(e^{-6B}/n^2\). A failure set of \(M\)-mass at least \(1/20\) with fewer than \(ne^{-C(1+J)^{12}}\) such steps per base would contradict this by counting over at most \(n^2\) bases. Each of the two marginal upper-tail tests discards at most \(1/100\) by data processing to that role. The good set thus has mass greater than \(9/10\). On it, let \(m\) be the distinct good third coordinates from the respective steps. The support assumption makes all these \(\mu_Z\) atoms positive, and Cauchy–Schwarz gives \(\sum 1/\mu_Z\ge m^2\). The two first-role atom bounds make the codegree at least \(e^{-14B}m^2/n^2\), giving the claimed uniform exponential lower bound.

The substantive result is a lower reference codegree at a scale exponential in a polynomial of the entropy budget. The remaining shared obligation is to use the resulting relative deficit to obtain a compatible weighted gain for arbitrary actual corner-free inputs.
