# Aggregate common-shift rounding and exact two-color capacity

Let \(A\) be a corner-free set in \(G^2\) for a finite abelian group of order \(n\), expressed by \(X_s=\{x:(x,s-x)\in A\}\). Fix a nontrivial subgroup \(H\), write \(m=|H|\), and put
\[
 q_H=\max_{0\ne h\in H}\frac{1+\lfloor \operatorname{ord}(h)/3\rfloor/
                                       \operatorname{ord}(h)}{2}
 \ \le\ \frac23.
\]
For every color \(s\), replace its fiber by the union \(Y_s\) of all \(H\)-cosets \(Q\) on which \(|X_s\cap Q|>q_H m\). This produces no corners with nonzero steps in \(H\). Taking the threshold \(2/3\) produces a fully corner-free set. In each row \(x\), \(Y\) has at most one occupied color from each color-coset of \(H\), so \(|Y|\le n^2/m\). The result requires only an aggregate measure of common translation stability to certify low loss:
\[
 E_H=\mathbb E_{h\in H}\sum_s |X_s\triangle(X_s+h)|,\qquad
 |A|\ \le\ \frac{n^2}{m}+\frac{E_H}{2(1-q_H)}.
\]
In exponent two, \(q_H=1/2\), and for all finite abelian groups the additive error is at most \(3E_H/2\).

## Exact two-color capacity

Fix distinct colors \(s,t\), set \(h=s-t\), and write \(r=\operatorname{ord}(h)\). On one orbit of \(\langle h\rangle\) in the first coordinate, enumerate the points cyclically as \(x_i=x_0+ih\), \(i\in\mathbb Z/r\). Give them states \(00,10,01,11\) according to simultaneous membership in \(X_s,X_t\). A double position \(11\) forces its successor to be absent from \(X_s\) and its predecessor to be absent from \(X_t\): otherwise a corner exists with base color \(t\), respectively \(s\), and the other color at the arms. These are exactly the forbidden transitions for this pair of colors. Adjacent positions cannot both be double. If two successive double positions are separated by exactly one intermediate position, that position must be \(00\).

If there are no double positions, the total occupancy across the two colors is at most \(r\). Otherwise partition the cyclic word into stretches starting at one double and ending immediately before the next double. A stretch has length at least two, and if its length is two its occupancy is two because the second position is \(00\). A longer stretch of length \(L\) has occupancy at most \(L+1\). There are at most \(\lfloor r/3\rfloor\) longer stretches. Consequently the total occupancy in the orbit is at most \(r+\lfloor r/3\rfloor\). This is sharp: for \(r\ge3\) put \(\lfloor r/3\rfloor\) double positions at gaps of length at least three, fill each immediate successor \(01\) and each immediate predecessor \(10\), and give remaining positions any single membership. This attains \(r+\lfloor r/3\rfloor\); for \(r=2\) all single positions suffice.

If \(h\in H\), each \(H\)-coset is a disjoint union of these \(r\)-orbits. Thus on each first-coordinate coset \(Q\),
\[
 \frac{|X_s\cap Q|}{m}+\frac{|X_t\cap Q|}{m}
 \le 1+\frac{\lfloor r/3\rfloor}{r}.
\]
In particular both color fibers cannot have relative density greater than \(q_H\) on the same \(Q\) if the colors are in the same \(H\)-coset.

## Why the simultaneous completion is valid

A prospective corner in \(Y\) with step \(h\in H\setminus0\) would have both colors dense in the same first-coordinate \(H\)-coset and the same color \(H\)-coset. The previous inequality forbids this. For corners with steps outside \(H\), the same density threshold \(q_H\) need not suffice. The simple simultaneous completion is guaranteed for **all steps** at threshold \(2/3\): jointly translate its points by \((k,-k)\), \(k\in H\), to preserve colors and step and keep each point in its original first-coordinate \(H\)-coset. The sum of the three probabilities of falling outside \(A\) is then strictly below one. This produces an actual corner.

For the counting conclusion and defect bound there is no need to preserve outside-\(H\) steps. At threshold \(q_H\), the rounded set is genuinely corner-free for steps in \(H\), which gives at most one color per \(H\)-coset at each row. It can also be made fully corner-free on a compatible restriction where all potential steps belong to \(H\), i.e. by intersecting with any product of two cosets of \(H\) and translating to \(H^2\). At threshold \(2/3\) the unrestricted rounding already has full corner-freeness.

The global threshold \(2/3\) is sharp for this particular completion, even in characteristic two. Take \(G=H\oplus\langle h\rangle\) binary and partition \(H\) as evenly as possible into three hole sets \(E_0,E_1,E_2\). Use only two colors \(0,h\):
\[
 X_0=H\setminus E_0,\qquad
 X_h=(H\setminus E_1)\ \cup\ ((H\setminus E_2)+h).
\]
The only possible nonzero step is \(h\). Arms in color \(0\) are impossible because it lies wholly in \(H\); arms in color \(h\) and base in color \(0\) require a first coordinate in the complement of all three holes, which is empty. For any fixed \(\tau<2/3\) and large \(H\), each of the three occupied cosets has density above \(\tau\). Rounding at \(\tau\) fills all three and creates corners of step \(h\).

## Aggregate energy calculation

On an \(H\)-coset \(Q\), let \(p_{s,Q}=|X_s\cap Q|/m\). The exact averaging identity
\[
 E_H=2m\sum_{s,Q}p_{s,Q}(1-p_{s,Q})
\]
holds because translation by a random \(h\in H\) sends each fixed position uniformly around its coset. Discarded input cells are in cosets of density at most \(q_H\), and each such coset contributes \(m p_{s,Q}\le m p_{s,Q}(1-p_{s,Q})/(1-q_H)\) to the loss. The retained mass is bounded above by the cardinality of the rounded set, at most \(n^2/m\). This proves the main defect inequality. Also, since there is at most one heavy color per pair of first-coordinate and color \(H\)-cosets, one has
\[
 m\sum_{s,Q} p_{s,Q}^2\le q_H |A|+(1-q_H)n^2/m
\]
by charging \(p_{s,Q}^2\le q_H p_{s,Q}\) on light cosets and \(p_{s,Q}^2-q_Hp_{s,Q}\le1-q_H\) on each heavy coset. Equivalently, if \(f(x,s)=1_A(x,s-x)\) with normalized uniform \(L^2\) norm on \(G^2\), then its projection averaging the first coordinate over \(H\) has squared norm at most \(q_H\delta+(1-q_H)/m\). By Parseval this controls the Fourier mass on first-coordinate characters trivial on \(H\), with no restriction on the characters in the second coordinate.

This is an exclusion of common low-defect translation invariance, not an unconditional concentration or density increment claim. To convert it into the original threshold one would need a mechanism forcing some large common subgroup (or few such subgroups on compatible palette parts) to retain more than the admitted fraction of the \(L^2\) mass. Generic sparse indicators have the opposite behavior, so flatness of the first-coordinate profiles alone cannot give that mechanism.
