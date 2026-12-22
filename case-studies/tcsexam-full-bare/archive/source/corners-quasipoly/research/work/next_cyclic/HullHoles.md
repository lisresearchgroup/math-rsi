# Quasipolynomial hull holes and full-hull corner counts

Let \(A\subseteq G^2\) be corner-free of positive density \(\delta\), and let \(S=\{(x,y):x\in X,y\in Y,x+y\in Z\}\supseteq A\) be any containing arithmetic hull. Write \(a=1+\log(1/\delta)\). There are absolute \(C_1,C_2>0\) such that
\[
 \log|G|\ge C_1 a^{13}
 \quad\Longrightarrow\quad
 |S\setminus A|/|G|^2\ge \exp(-C_2 a^{13}).
\]
Both inequalities can use exponent 12 for cyclic \(G\). In the cyclic case it also gives the same order of lower bound for ordered corner counts in a full hull of density \(\delta\) once the ambient size gate holds.

## An elementary averaging consequence of local one-dimensional Roth

By [LocalRoth.md](LocalRoth.md), there is an integer \(L\le\exp(Ca^{12})\), depending only on \(\delta\), such that every subset of \(\{0,\ldots,L-1\}\) of density at least \(\delta/4\) has a nontrivial integer three-term progression. Embed this interval in the odd cyclic group of order \(2L+1\), where the same progression condition holds by the no-wrap inequality. Choose the constant in \(L\) large enough for the factor-three density loss.

Let \(G=\mathbb Z/n\mathbb Z\) with \(n\ge L^2\), and let \(B\subseteq G\) have density at least \(\delta/2\). Take \(s\) uniform in \(G\), and \(t\) uniform among elements of order at least \(L\). There are at least \(n/2\) such \(t\), since a cyclic group has at most \(j\) elements of exact order \(j\), and \(\sum_{j<L}j\le L^2/2\). The map \(i\mapsto s+it\) is injective for \(0\le i<L\). The average density of its preimage of \(B\) is at least \(\delta/2\), so the preimage density is at least \(\delta/4\) with probability at least \(\delta/4\). In that case the sample contains a progression in \(B\) at indices \(i,i+j,i+2j\) with \(j\ge1\), and the group step \(h=jt\) satisfies \(2h\ne0\).

A fixed ordered progression \((x,x+h,x+2h)\) arises in this way with probability at most \(2L^3/n^2\). There are at most \(L^2\) candidate pairs of index parameters \(i,j\). The equation \(jt=h\) in a cyclic group has at most \(j\le L\) solutions, and each then determines \(s=x-it\). Divide by at least \(n^2/2\) equally likely samples. A union bound therefore gives at least \(\delta n^2/(8L^3)\) ordered progressions of step \(h\) with \(2h\ne0\) in \(B\).

## Cyclic hull holes and corners

At least \(\delta/2\) of the \(n\) diagonals of \(A\) have density at least \(\delta/2\), so their total number \(Q\) of ordered diagonal progressions with \(2h\ne0\) is at least \(\delta^2 n^3/(16L^3)\).

For a midpoint \((x,y)\) and step \((h,h)\), the crossed points \((x+h,y-h)\) and \((x-h,y+h)\) are in \(S\), by their individual coordinates and the midpoint sum. At least one must lie outside \(A\), since together with the earlier endpoint they would form a corner of step \(2h\). For a prescribed crossed point and choice of crossing orientation, its \(h\) determines the midpoint. The middle points inject into a fixed sum fiber and there are at most \(n\) choices. Thus \(Q\le2n|S\setminus A|\), and \(|S\setminus A|/n^2\ge\delta^2/(32L^3)\).

For a full hull \(A=S\), run the same diagonal averaging without a corner-free hypothesis. Every such progression yields a corner of step \(2h\). A prescribed base and prescribed corner step come from at most two choices of \(h\) in a cyclic group, so there are at least \(Q/2\) ordered corners.

## All finite abelian groups

A pair of subgroup cosets restricts any containing arithmetic hull to another hull after translation. At least \(\delta/2\) of those slices have relative density at least \(\delta/2\). Bounds uniform at that lower density thus average to a global bound with only a factor \(\delta/2\) lost. A subgroup slice only counts corners whose steps lie in that subgroup. The global normalization for arbitrary (G) is not obtained by this averaging.

For holes, take invariant factors \(m_1|\cdots|m_r\), all \(m_i\ge2\). If \(\log m_r\ge C a^{12}\) for a sufficiently large absolute \(C\), use the cyclic subgroup of order \(m_r\) and the preceding bound on every good slice. Otherwise \(r\ge(\log|G|)/(Ca^{12})\), so the stated ambient size gate forces \(r\ge k=\lceil50\log(16/\delta)\rceil\). With a prime \(p\mid m_1\), slice over the elementary abelian subgroup of rank \(r\). The [rank-based hole bound](../resume_root/FullSupportRank.md) gives relative hole density at least \(\delta/(8p^k)\) on each good slice. Since \(\log p\le\log m_r\le Ca^{12}\), this is at least \(\exp(-O(a^{13}))\), as desired after averaging. This does not provide a way to reach a sufficiently near-full hull from unrestricted \(A\).

## Full-hull supersaturation in any odd-order group

The local proof directly gives a normalized progression-count bound in any odd-order abelian group. For an ordinary set \(A_0\subseteq G\) of density \(\delta\), write
\[
 Q_0=n^{-2}\#\{(x,v):x-v,x,x+v\in A_0\}
\]
including zero steps. Then \(Q_0\ge\exp(-C(1+\log(1/\delta))^{12})\). Here are the modifications to [LocalRoth.md](LocalRoth.md).

Suppose \(Q_0\) were below this bound, with its absolute constant to be chosen. During density iteration each localized \(A\) is a translate of a subset of \(A_0\), so its normalized global count is at most \(Q_0\). The iteration bounds apply until it terminates or increases density above one. They give rank \(O(a_0^9)\) and smallest inverse log width \(O(a_0^3)\), where \(a_0=1+\log(1/\delta)\); hence each of the ambient sets \(B^+=B_{1+\lambda_1}\), \(C\), \(B_1\) in that proof has density at least \(\exp(-O(a_0^{12}))\).

For \(u\in B^+\) let \(M(u)\) be the expected cardinal endpoint sum
\[
 M(u)=\mathbb E_{d\sim\nu}
     1_A(u+d/2)
     \sum_x 1_{(A-u)\cap B_1}(x)\,1_{(A-u)\cap B_1}(d-x).
\]
For each fixed \(d\), the map \((u,x)\mapsto(u+d/2,x-d/2)\) is injective and sends the admissible pairs in the unweighted sum to the midpoint and step of a progression in the current \(A\). Thus the sum over \(u,x\) for every fixed \(d\) is at most \(n^2Q_0\), and after averaging over the probability \(\nu\) we get
\[
 \mathbb E_{u\in B^+}M(u)\le n^2 Q_0/|B^+|.
\]
By the ambient density bounds and the choice of a large constant in \(Q_0\), this is at most \(10^{-5}\alpha^3|B_1|\) at every stage. Markov gives \(M(u)\le 10^{-4}\alpha^3 |B_1|\) on at least nine tenths of the centers. Intersect with the two density-good events in the common-center argument to choose one center satisfying all three. The midpoint event has \(\nu\)-mass at least \((1-\eta)\alpha\). The \(
u\)-mass inside this event on which the raw endpoint cardinal sum exceeds \(\beta^2|B_1|/20\) is at most
\[
 \frac{20 M(u)}{\beta^2|B_1|}\le 0.003\alpha.
\]
Thus the signed deficit \(L(d)\le-0.9\) still holds on \(\nu\)-mass at least \(\alpha/2\). The same moments and iteration give a density greater than one, a contradiction. In this argument the old small-\(|B_1|\) terminal alternative is unnecessary because the assumed small count already bounds the raw endpoint sum on the required event. Choosing \(n\ge\exp(C' a_0^{12})\) with \(C'>C\) makes the zero-step contribution \(\delta/n\) negligible, so the nonzero-step progression count itself is quasipolynomially large.

For a full arithmetic hull, apply this to each good diagonal and then use the crossing at steps \(2h\) as in the cyclic argument. There is no multiplicity from doubling in odd order. This gives normalized global full-hull corner supersaturation of scale \(\exp(-O(a^{12}))\) in any odd-order group.
