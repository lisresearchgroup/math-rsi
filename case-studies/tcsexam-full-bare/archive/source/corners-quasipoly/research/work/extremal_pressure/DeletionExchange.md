# Exchange bounds for individually admissible holes

Let \(G=\mathbb F_2^d\), let \(n=|G|\ge2\), and let \(A\subseteq G^2\) be a cardinality-maximizing corner-free set. Write \(\operatorname{Safe}(B)\) for the points that have no witness consisting of two distinct occupied points in \(B\). For a deletion set \(D\subseteq A\), put \(B=A\setminus D\) and \(U=\operatorname{Safe}(B)\setminus A\).

For \(|D|=1\), on every role line through the deleted point, the newly admissible holes together with that point form a Sidon set. If the newly admissible holes lie on more than one role line, there are exactly two and they belong to the same square. Consequently
\[
 |U|\le \max\left(2,\frac{\sqrt{8n-7}-1}{2}\right).
\]
For arbitrary \(k=|D|\ge1\),
\[
 |U|\le 3k(48n)^{1-2^{-k}}. \tag{1}
\]
The same exponents hold for \(\operatorname{Safe}(B)\setminus B\) on a fixed line, with the factor \(3k\) removed. For a given line, the exponent can instead use the size of any subdeletion that already makes a chosen set of its holes individually admissible.

## Conflict graph on one role line

The three roles are \(x,y,x+y\). In characteristic two, a permutation of roles or a translation maps corner-free sets to corner-free sets. In fact every three points of a nonzero binary square form a corner, and both maps send squares to squares. Set the chosen line to \(x=0\), and identify the points of \(\operatorname{Safe}(B)\setminus B\) on the line with their second coordinates.

For distinct individually admissible \(t,u\), draw an arc \(t\to u\) if \((t+u,t)\in B\). These are the only possible third vertices of corners involving two specified points of the line: the square through \((0,t),(0,u)\) has other vertices \((t+u,t),(t+u,u)\). If both arcs were present, either line point would have a witness from these other vertices, in violation of individual admissibility. Thus this is an orientation of a simple conflict graph. Every independent set in the conflict graph can be adjoined to \(B\), because a corner cannot contain three points of the line. Cardinality maximality of \(A\) gives independence number at most \(k\).

The conflict graph cannot contain a clique on an additive quadruple \(a,b,c,d\) of distinct labels satisfying \(a+b+c+d=0\). Suppose a clique exists. Whenever \(a\to b,c\), the arc points \((a+b,a),(a+c,a)\) lie on a square whose two remaining points are \((a+b,d),(a+c,d)\). Thus \(d\to c,b\) are absent. The clique forces \(b,c\to d\). Every tournament on four vertices has some vertex with at least two outgoing arcs. Choose this to be \(a\) and name its two outgoing neighbors so that \(b\to c\). Now \(b\to c,d\), so the same implication forces \(c\to a\), contradicting \(a\to c\).

With one deletion, the conflict graph is a clique. Its labels thus have distinct sums of unordered pairs. Their number \(s\) satisfies \(\binom{s}{2}\le n-1\). On a line through the deleted point, one of the labels belongs to the deleted point, as it can always be adjoined back to \(B\).

If the deleted point is the origin in role coordinates, its three lines have nonzero points of the form \((0,t,t)\), \((t,0,t)\), or \((t,t,0)\). A pair of newly admissible points on distinct lines can be adjoined together unless they share a role coordinate, since any pair in a corner shares a role coordinate. Thus their nonzero labels must agree. If more than one line has newly admissible holes, all labels on all those lines must equal the same nonzero \(t\). All such holes lie in the step-\(t\) square through the deleted point. Each had a witness containing the deleted point, so some other vertex of this square belongs to \(A\). That leaves at most two holes.

## Larger deletions

Consider any set of \(s\ge3\sqrt n\) conflict-graph vertices on a line. Write \(P=\binom{s}{2}\), and let \(r_g\) count unordered pairs of labels with sum \(g\ne0\). The number \(Q\) of additive quadruples among these vertices is exactly \(\frac13\sum_{g\ne0}\binom{r_g}{2}\). Two distinct pairs of the same sum are disjoint, and a quadruple is counted once for each of its three partitions into two pairs. Since \(P\ge2(n-1)\) and \(P\ge s^2/4\), Cauchy–Schwarz yields
\[
 Q\ge \frac{P^2/(n-1)-P}{6}
 \ge \frac{s^4}{192n}.
\]
Every quadruple contains a nonedge. A prescribed pair lies in at most \(s/2\) quadruples, since the other two labels must sum to the same value and pairs of that sum are disjoint. Therefore the average number of nonneighbors of a vertex is at least \(4Q/s^2\ge s^2/(48n)\).

Set \(T_j=(48n)^{1-2^{-j}}\) for \(j\ge0\). A set of at least \(T_j\) vertices has an independent set of size \(j+1\). The case \(j=0\) uses one vertex. For \(j\ge1\), select a vertex with at least \(T_j^2/(48n)=T_{j-1}\) nonneighbors and apply induction among them. Here \(T_j\ge3\sqrt n\) for all \(j\ge1\). Apply this conclusion with \(j=k\) to bound the number of newly admissible holes on any line.

Cardinality maximality also implies \(\operatorname{Safe}(A)=A\). Every newly admissible hole had an old witness, and every old witness for it meets \(D\). The deleted point of any such witness and the hole share a role. Consequently \(U\) is covered by the at most \(3k\) role lines through deleted points. This proves (1).

An outside point with precisely one old witness becomes individually admissible on deleting either of its two occupied witness points. Conversely, every newly admissible hole after deleting one point had precisely one old witness. Indeed all old witnesses for a fixed hole in a binary group form a matching: each other point determines the unique step of its square with the hole, and the square contains at most two occupied points. In particular the bound for single deletions gives at most \(\max(1,(\sqrt{8n-7}-1)/4)|A|\) one-witness holes over the full ambient plane. The argument applies to both types of partner simultaneously, strengthening the earlier [sum-free exchange](../poly_resume/ExtremalWitnessExchange.md).

For a uniformly sampled old witness at an exterior point, the probability it is the only witness is \(|\{v:W_A(v)=1\}|/\sum_v W_A(v)\). The [global witness identity](../poly_resume/ExtremalWitnessExchange.md) bounds the denominator below by \(3|A|(\delta n-1)\), where \(\delta=|A|/n^2\). For \(n\ge4\) and \(\delta n>1\), the probability is therefore at most \((\sqrt{8n-7}-1)/(12(\delta n-1))\).

Estimate (1) keeps a power saving for constant deletion budgets. The behavior under constant-proportion thinning and a density increment for unrestricted corner-free sets remain open.
