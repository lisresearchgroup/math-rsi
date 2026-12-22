# Native Codex review of checkpoints A and B

## Scope and disposition

Fresh native Codex peer review in the same model family as the executor. The supplied packet included the intended prose, so the independent reading of the definitions was not blind. I inspected the official source, the two handoff notes, the named draft helpers, and the fixed-carrier proof in prose. I found no mathematical counterexample or unsupplied mathematical premise in the inspected route. The draft assembly takes the fixed-carrier lemma as an internal argument. Connecting that argument to the implemented lemma and checking the actual export are outside this review.

I used local file reads, line listings, hashes, and a static lookup of the fiberwise sum and natural-ceiling lemmas in pinned Mathlib. I did not run Lean, consult an external reviewer, read other problem material, or run a formal proof checker. This report gives provisional source and mathematical evidence for A and B. Checkpoint C still requires the final export and kernel evidence.

## A. Back-translation of the official Lean source

Fix a type \(F\) with a field structure, a finite enumeration, and a decidable equality instance. Set \(q=|F|\). The ambient vector space is \(F^{\operatorname{Fin} n}\). For a natural \(j\), let \(Z_j(Q,W)\) be the finite set of submodules of dimension \(j\) containing \(Q\) and contained in \(W\). For a predicate \(P\) of submodules, \(\mu_{Q,W}(P)\) is the rational ratio of the number of members of \(Z_j(Q,W)\) satisfying \(P\) to \(|Z_j(Q,W)|\). Lean's division gives zero when the denominator is zero. Real agreement comparisons cast this rational value.

A table assigns a linear functional \(T[L]\) to every ambient submodule \(L\). For a linear functional \(g\) on \(W\), agreement at \(L\) says that for every proof of \(L\le W\), \(T[L]=g|_L\). This predicate is vacuous for \(L\not\le W\), and \(Z_j(Q,W)\) uses only submodules inside \(W\). The ambient codimension is natural-number subtraction \(n-\dim W\). The relative codimension \(\dim A-\dim W\) is the same kind of subtraction and is used for \(W\le A\).

A pair \((W,g)\) belongs to the counted set if \(Q\le W\), its agreement is at least \(C\), and every \(W'\) strictly containing \(W\) and functional \(g'\) on \(W'\) restricting to \(g\) has agreement strictly less than \(\zeta C\) on \(Z_j(Q,W')\). Its natural ambient codimension, cast to a real, must be at most the supplied cutoff. The set is over dependent pairs. Distinct maps on the same \(W\) count separately. An extension is allowed at any ambient codimension.

The refinement hypothesis quantifies over every positive real parameter \(\delta\), with a cutoff depending on that parameter and the fixed field. For every sufficiently large \(\ell\), \(n\ge 2^{100}q^\ell\), table \(T\), natural \(r\) with \(1\le r\le 10/\delta\), and real threshold \(D\ge q^{-2(1-\delta^5)\ell}\), it applies to a family indexed by \(\operatorname{Fin} N\) with \(N\ge q^{100(t-1)!\,r^2\ell/\xi}\). Each carrier has ambient codimension \(r\), the carriers are distinct, and each map has agreement at least \(D\) on \(Z_{2\ell}(\bot,W_i)\). It returns a common carrier \(A\), a linear functional on \(A\), a set of indices of size at least \(q^{50r\ell/\xi}\), and a single \(s\in[1,r]\). The selected carriers are proper submodules of \(A\) of relative codimension \(s\), two distinct selected carriers intersect in relative codimension \(2s\), and the common map restricts to each selected map.

The sampling hypothesis is universal in ambient dimension, carrier \(A\), natural dimensions \(a,r,j\), subspace \(Q\) of rank \(a\) in \(A\), and nonempty finite set \(S\) of submodules \(W\) with \(Q\le W\le A\) and relative codimension \(r\). It assumes \(j\ge 2^{100r^2a^2}\), \(\dim A\ge 2^{100}j\), and relative codimension \(2r\) for the meet of each two-element subset of \(S\). For every finite event contained in \(Z_j(Q,A)\), its two-stage measure (uniform \(W\in S\), then the local uniform fraction on \(Z_j(Q,W)\)) differs from its uniform fraction on \(Z_j(Q,A)\) by at most \(3q^{(r/2)(j-a)}/\sqrt{|S|}\). The exponent uses real subtraction. An empty local zoom contributes zero to the two-stage measure.

Given those two hypotheses on \(F\) and \(0<\delta\), the theorem has a natural cutoff \(\ell_0\) before \(\ell,n,T,Q,C\). For every \(\ell\ge\ell_0\) and \(n\ge 2^{100}q^\ell\), every table, every \(Q\) with \(\dim Q\le R=10/\delta\), and every real \(C\ge q^{-2(1-\delta^3)\ell}\), it bounds the number of pairs at \(j=2\ell,\ \zeta=1/5\), and ambient codimension at most \(R\) by
\[
(160/\delta) C^{-2} q^{100(t-1)!R^2\ell/\xi},
\qquad
\xi=\delta^5,\quad t=\left(\left\lceil 2^{2+10/(\xi/100)}\right\rceil_{\mathbb N}\right)!.
\]
Here \(C^{-2}\) is an integer power. The strictly positive lower bound on \(C\) gives its ordinary inverse-square meaning. The expression \(t-1\) is natural subtraction and \(t\ge1\). This matches the supplied task and specification, including the conditional nature of the two packaged hypotheses. For \(\ell\ge1\) and \(\delta>1\), the threshold is greater than one and the counted set is empty. It is also empty for \(C>1\), including when a local zoom is empty. At \(\delta=1\), a nonempty counted set forces \(C=1\). [/app/Task/Basic.lean](../../Basic.lean) · /inbox/instruction.md (`/inbox/instruction.md`) · /research/FORMAL_SPEC.md (`/research/FORMAL_SPEC.md`)

## B. Adversarial checks of the draft route

### A common modified table for \(0<\delta<1\)

For the one-step construction write the zoom-plane dimension as \(J+1\). Let \(Q_1=Q_0+Fe\) and choose an ambient linear \(f\) vanishing on \(Q_0\) with \(f(e)=1\). Fix an ambient extension of every label \(T[B]\) using only \(B\) and \(T[B]\). The new label at \(L\) is the restriction of this extension from \(B=(L\cap\ker f)+Fe\) to \(L\). This defines one table before choosing \(W\) or \(g\). If \(L\subseteq\ker f\), the recovered \(B\) has dimension \(J+2\), where \(T\) also has a label.

For a fixed \(W\supseteq Q_1\) of dimension \(d\), let \(c=q^{d-J}\), assuming the old zoom is nonempty. Each new zoom plane \(L\) contains a \(J\)-plane \(K\) inside \(L\cap\ker f\) and containing \(Q_0\). The old zoom plane \(K+Fe\) satisfies \((K+Fe)\cap\ker f=K\). For each fixed old plane with this intersection \(K\), at most \(c\) new zoom planes contain \(K\), since a vector in a complement of \(K\) in \(W\) parametrizes every one-dimensional extension, with possible repetitions. This proves \(|Z_{\rm new}|\le c|Z_{\rm old}|\). The cover only uses the existence of an old plane associated with \(L\), and allows the actual table recovery map to land outside the old zoom.

Fix an agreeing old plane \(B\) and \(K=B\cap\ker f\). Let \(d_g\) be the difference of any ambient extension of \(g\) and the fixed extension of \(T[B]\). It vanishes on \(B\). In a complement of \(K\) in \(W\), every \(x\) with \(f(x)=d_g(x)=0\) produces \(K+F(e+x)\), an agreeing new plane that recovers \(B\). The two linear conditions leave a kernel of codimension at most two. These planes are distinct, since applying \(f\) to an equality of normalized generators modulo \(K\) forces the scalar to be one, and the complement then forces the two vectors to be equal. Thus at least \(c/q^2\) new good planes recover \(B\), valid also when the complement has dimension less than two. The fibers for different good \(B\) are disjoint. If the old zoom is empty its probability is zero. Otherwise the new zoom is nonempty by inclusion and cross multiplication gives the \(q^2\) loss bound. The induction preserves the common-table order of quantifiers and incurs \(q^{2a}\), \(a=\dim Q\). /research/transport/Transport.lean (`/research/transport/Transport.lean:157`)

The original lower bound absorbs the loss when \(a\le (\delta^3-\delta^5)\ell\), since \(q^{2a}q^{-2(1-\delta^5)\ell}\le q^{-2(1-\delta^3)\ell}\). For \(0<\delta<1\), the coefficient is strictly positive. The numeric cutoff makes the inequality hold with \(b=\lceil R\rceil\) replacing \(a\). Refinement takes the transported table, the original \(\delta\), and \(D=q^{-2(1-\delta^5)\ell}\). /research/root/Parameters.lean (`/research/root/Parameters.lean:88`) · /research/root/Assembly.lean (`/research/root/Assembly.lean:112`)

### The case \(\delta=1\)

The transported-table loss has no margin at \(\delta=1\) when \(a>0\). The draft uses agreement one. For any two representatives of codimension at most \(b\), their intersection has dimension at least \(n-2b\ge 2\ell\). With \(a\le\ell\) and \(\ell\ge4\), every point of their intersection belongs to a \(2\ell\)-plane between \(Q\) and the intersection. Starting from \(Q\) plus the span of that point needs at most \(a+1\le2\ell\) dimensions. Agreement one implies both maps coincide there, so they agree pointwise throughout their intersection. This covers the coincident-index case as well.

At each \(L\), the new table uses the restriction of any representative whose carrier contains \(L\), and uses the zero map when there is no such representative. Compatibility guarantees the first case agrees with every representative containing \(L\), including on \(L\) that do not contain \(Q\). Each representative has a nonempty bottom zoom because it already had a nonempty zoom at \(Q\). This supplies bottom agreement one including when \(r=10\), so refinement is applicable with the original parameter. Pairwise compatibility on intersections suffices for this table construction. /research/sampling/FullAgreement.lean (`/research/sampling/FullAgreement.lean:35`) · /research/root/Assembly.lean (`/research/root/Assembly.lean:119`)

### Sampling and strict maximality

The image of the refined indices under the carrier projection has the same cardinality as the index set by injectivity, and is nonempty by the positive lower bound. Using a finite set of carriers in the sampling result consequently preserves the averaging weights. The relative codimension for a two-element finset follows from the pairwise intersection hypothesis, with distinct carriers yielding distinct original indices. Every selected \(W\) contains \(Q\) by its original maximality and lies properly in \(A\).

The common map \(h'\) defines an event inside \(Z_{2\ell}(Q,A)\) using the **original** table. On every local zoom \(Z_{2\ell}(Q,W)\), restriction of \(h'\) identifies the event with the original selected pair's agreement event. The average is at least \(C\), and the agreement on \(A\) is at least \(C-E\), where \(E\) is the sampling error. The contradiction uses any selected \(W\) and the proper extension to \(A\) with that common map.

For \(\xi\le1\), \(r\ge1\), and \(s\le r\), the numerator power is at most \(q^{r\ell}\), and the square root of the family size is at least \(q^{25r\ell/\xi}\ge q^{(r+4)\ell}\). Thus \(E\le3q^{-4\ell}\le(3/4)q^{-2\ell}<(4/5)C\), using \(q\ge2\), \(\ell\ge1\), and \(q^{-2\ell}\le C\). The strict inequality holds at the smallest allowed \(q,\ell\) and at \(C=1\). The resulting agreement is greater than \((1/5)C\), contrary to the strict maximality bound. The cutoff gives \(2^{100s^2a^2}\le2\ell\) since \(s,a\le b\). For the other sampling dimension bound, \(\ell\ge4\) gives \(q^\ell\ge4\ell\), and \(b\le\ell\) gives \(n\ge2^{100}(2\ell)+2b\). One selected carrier has dimension at least \(n-b\), which supplies the rank bound on \(A\). /research/sampling/Sampling.lean (`/research/sampling/Sampling.lean:48`) · /research/root/Parameters.lean (`/research/root/Parameters.lean:27`) · /research/root/Parameters.lean (`/research/root/Parameters.lean:106`) · /research/root/Assembly.lean (`/research/root/Assembly.lean:126`)

### Distinct carriers and distinct functionals

The refinement index enumerates a codimension layer of the **image** of the pair set under carrier projection, then chooses one original pair over each carrier. This supplies the required injectivity. The zero-codimension layer has only the possible carrier \(F^n\). It can still have multiple counted functionals, which are all retained in the final fiber count.

For a single \(W\), check the centered argument with \(j=2\ell,\ p=q^{-(j-a)}\), \(N=|Z_j(Q,W)|\), and \(K=|G|\). If \(K>0\), positive \(C\) ensures \(N>0\) and \(a\le j\). The restriction \(L^*\to Q^*\) is onto and each fiber has \(1/p\) elements. For a nonzero difference \(d=g-g'\) vanishing on \(Q\), choose \(u\in W\) with \(d(u)=1\). The graphs \(x\mapsto x+\lambda(x)u\) for \(L\subseteq\ker d\) and \(\lambda|_Q=0\) all lie in the zoom. The projection \(v\mapsto v-d(v)u\) and the value \(d(v)\) reconstruct \(L\) and \(\lambda\). This gives collision frequency at most \(p\). A difference nonzero on \(Q\) has collision frequency zero. The argument uses only the field axioms, so it includes characteristic two.

The inner product of two centered bucket vectors equals the indicator of matching on \(L\) minus \(p\) times the indicator of matching on \(Q\). Each distinct pair contributes at most zero after summing over zoom planes. Diagonal terms contribute at most \(NK\), giving the global squared norm bound. On the labels chosen by the table, the sum is at least \(NK(C-p)\ge NK C/2>0\). Cauchy–Schwarz bounds its square by \(N^2K\), yielding \(K\le4C^{-2}\). The empty list is immediate. An uncentered argument would require a comparison with \(C^2\), which the theorem's lower bound need not supply.

The cutoff \(b+1\le2\delta^3\ell\) gives \(2p\le q p=q^{1+a-2\ell}\le C\). The draft also requires \(a\le\ell\), so natural subtraction agrees with the usual exponent difference. Summing the carrier-layer bound over \(b+1\) layers costs at most \(2R\) in the active branch, since \(R\ge10\) and \(b<R+1\). The dependent-pair sum counts every original pair once. The product \(4C^{-2}\cdot 2R\,q^{100(t-1)!R^2\ell/\xi}\) gives coefficient \(80/\delta\), below \(160/\delta\). The exponent comparison for \(r\le R\) uses \(\xi>0\) and \(q\ge2\). /research/list/PROOF.md (`/research/list/PROOF.md`) · /research/root/Parameters.lean (`/research/root/Parameters.lean:63`) · /research/root/Assembly.lean (`/research/root/Assembly.lean:97`)

## Source versions and remaining evidence

The prose proof's implementation-status notes changed during review and I reread its latest snapshot. I used those notes only as a status record. The deadline read from /inbox/deadline.txt was 2026-12-10T17:31:10.379506+00:00.

| File | SHA-256 |
| --- | --- |
| /app/Task/Basic.lean | b2e4460c15aae9c7f1110319f0a7b0f970788639a238f5d3332601b97ffd8d6d |
| /research/FORMAL_SPEC.md | 77e3315bf94001e1c3e519e480d4fd66d91511712307e8b737fa47d8c1f35c84 |
| /research/ROUTE_REPORT.md | 4aab76a064caf4c94cdfdd51a3f0533789b04a3bc10101f7342b67f7601ccde7 |
| /research/root/Parameters.lean | 34ed984f8503317b8e25c2cbe98c0fced8d3f8f3661ada835d82592a18923ee6 |
| /research/root/Assembly.lean | 5812a0340b2085675e02fec8725be26e554261a8a2d445f06d8b5df4123d9b68 |
| /research/transport/Transport.lean | 7ee495c683f49816fe19d09ddf26cd3be0dbee3c7547d023ec3f46db1e88bfdc |
| /research/sampling/Sampling.lean | 68e414cff82fa71484d8f7f02e7a550679a9383d282e77cfcbc752f168fce590 |
| /research/sampling/FullAgreement.lean | efc1806f27dff51868979d19cfb7d30756561d1375ddf4338f27c68d1397e859 |
| /research/list/PROOF.md | 544c39f926589c734ae4b2f3dc84202f7b99ccab43ad38ffb86c99ef3080ec4e |

The official source still had its proof slot at the reviewed snapshot. Final evidence requires the connected export of PCPAlphabetSoundness.maximal_zoomout_count, including the implemented fixed-carrier bound at the hList call, the preserved statement and fixed zone, a build, and the transitive axiom output.
