# Holes in adaptive sum-fiber enclosures

Let \(G\) be a finite abelian group of order \(n\). Write \(X_s=\{x:(x,s-x)\in A\}\) for the sum fibers of a corner-free set \(A\). Suppose that each nonempty fiber has an enclosure \(U_s=a_s+H_s\) with \(X_s\subseteq U_s\). Put \(\delta=|A|/n^2\) and \(\eta=n^{-2}\sum_s|U_s\setminus X_s|\), counting empty fibers as having empty enclosures. The subgroups \(H_s\) may vary.

## Sharp pair bounds

Take two colors \(s,t\), put \(h=s-t\ne0\), and suppose \(Q=U_s\cap U_t\) is nonempty. Let \(K=H_s\cap H_t\), so \(Q\) is a coset of \(K\). If \(h\in H_s\), the two completed fibers have a corner at every first coordinate of \(Q\), with base in color \(t\) and arms in color \(s\). Reversing the colors is possible exactly when \(h\in H_t\). Any completed corner of the pair belongs to one of these two cases because its base and vertical arm have the same first coordinate and the arms have first coordinates separated by the step.

- If \(h\in H_s\setminus H_t\), the real fibers satisfy
  \[
  |Q\setminus X_t|+|Q\setminus X_s|+|(Q+h)\setminus X_s|\ge |K|.
  \]
  For each \(x\in Q\), at least one of the memberships \(x\in X_t\), \(x\in X_s\), \(x+h\in X_s\) fails. The two traces \(Q,Q+h\) in \(U_s\) are disjoint, since \(h\notin H_t\). Thus the bound sums actual holes without double charging. For only these two colors, equality is achievable by partitioning \(Q\) according to which of the three memberships is missing and filling the other points.
- If \(h\in H_s\cap H_t\) has order \(r\), then
  \[
   |Q\setminus X_s|+|Q\setminus X_t|\ge (1-\lfloor r/3\rfloor/r)|K|.
  \]
  Here the two-color cyclic occupancy count applies separately on each \(\langle h\rangle\)-orbit in \(Q\). Each orbit can contain at most \(r+\lfloor r/3\rfloor\) occupied positions across the two colors. For the count, a double position in cyclic order forces the next position to miss \(s\) and the previous to miss \(t\). Double positions are separated by at least two places, and a gap of length two has an empty intermediate position. In the stretches from one double position to just before the next, only stretches of length at least three can contribute more occupied places than length, by at most one each. There are at most \(\lfloor r/3\rfloor\) of those stretches. This also covers no doubles by counting at most one occupancy per position. The resulting bound is sharp, by placing \(\lfloor r/3\rfloor\) doubles at gaps of length at least three and filling all remaining positions with permitted single memberships. [Earlier two-color capacity](../next_fiber/CommonShiftRounding.md)

Suppose in particular all subgroup indices are at most \(B\). A completed corner has one of the two forms above, and \(|H_s|,|H_t|\le B|K|\). So completing all enclosures is corner-free if every relative hole fraction is strictly below \(1/(3B)\). In exponent two the first and second bounds both require at least \(|K|\) holes between the two colors. The completion therefore works with relative hole fractions strictly below \(1/(2B)\). The earlier common-shift criterion gives the general \(1/(3B)\) threshold. The capacity distinction improves the binary threshold and removes duplicate hole charges for the one-orientation case. [Earlier common-shift criterion](../accel_root/AffineRounding.md)

Both thresholds are sharp for completing every prescribed enclosure. Take \(G=K\oplus V\oplus W\), with \(|V|=|W|=B\), and the two first-coordinate enclosures \(K\oplus V\) and \(K\oplus W\). Choose the two colors to differ by \(0\ne h\in K\). Complete both enclosures outside their intersection \(K\). In exponent two, on each \(h\)-pair in \(K\), give one position to each color. The original two-color set is corner-free and both relative hole fractions are \(1/(2B)\). When \(h\) has order three, use the states \(11,01,10\) around each orbit, with the first coordinate recording membership in the arm color for increment \(h\). Each color then has relative hole fraction \(1/(3B)\). In either case completion introduces corners. These examples are available over the relevant prime field with \(B\) any power of that prime. They concern simultaneous completion. A density bound could still hold by retaining a suitable part of the input.

## Aggregate hole budget for all finite abelian groups

If \(\eta\le\delta^2/48\), the exact affine-fiber theorem already gives \(\log n\le O((1+\log(1/\delta))^2)\). To see this, first discard all colors with \(|U_s|<\delta n/4\), costing at most \(\delta n^2/4\) points. Every other color has index at most \(4/\delta\). Next discard colors whose relative hole fraction is at least \(\delta/12\). Their total occupied mass is at most \((12/\delta)\eta n^2\le\delta n^2/4\). The remaining fibers have at least \(\delta n^2/2\) points and can be completed by the stated threshold. In exponent two the same proof with relative hole cutoff \(\delta/8\) works for \(\eta\le\delta^2/32\). [Exact affine-fiber theorem](../accel_root/AffineFibers.md)

## Constant-relative holes on a cyclic slice

There is a different estimate with no reciprocal-index loss in hole occupancy. Fix any subgroup \(L\le G\) of order \(m\), and write
\[
  \mathcal L=\{L\cap H_s: X_s\ne\varnothing\}.
\]
For \(0<\alpha\le1\),
\[
 \delta\le \alpha+ 2\eta+\frac1m
    \sum_{J\in\mathcal L:\ [L:J]\le 1/\alpha}[L:J].
\tag{1}
\]
If \(L\) has exponent two, replace \(2\eta\) by \(\eta\). To prove this, work on a translated slice \((a+L)\times(b+L)\). Each enclosure fiber in this slice is obtained by intersecting its original first-coordinate enclosure with \(a+L\), as the second-coordinate condition is then automatic for colors in \(a+b+L\). A nonempty intersection is a coset of \(J=L\cap H_s\). Discard enclosures of size below \(\alpha m\), costing at most \(\alpha m^2\) slice points. For all other enclosures, discard fibers with relative occupancy at most \(2/3\), or at most \(1/2\) in exponent two. This charges at most twice the slice holes, or at most the slice holes in exponent two.

For the surviving fibers fix a direction \(J\) of index \(b_J=[L:J]\). Among all colors in each given coset of \(J\) and each given first-coordinate coset of \(J\), at most one survives. Indeed any two such colors have difference in \(J\) and their sum fibers occupy more than the admitted two-color capacity in their shared first-coordinate coset. This counts at most \(b_J^2\) surviving fibers in the direction \(J\), of size at most \(m/b_J\) each. Summing the bound \(m b_J\) over directions, then summing over all translated slices, proves (1). Enclosures with empty restricted input contribute no points, and the total slice holes still add to \(\eta n^2\).

When \(L\) is cyclic, at most one direction has each given index, so the sum in (1) is at most \(\alpha^{-2}\). For \(\lambda=\delta-2\eta>0\), choose \(\alpha=2\lambda/3\) to conclude
\[
 |L|\le \frac{27}{4\lambda^3}.
\]
Thus a fixed relative hole budget \(\eta\le c\delta\) for any \(c<1/2\) suffices to bound the length of the largest cyclic subgroup by \(O_c(\delta^{-3})\), even when original enclosures use arbitrarily many directions. If the number of intersection directions on a subgroup \(L\) is at most \(R\), then the sum in (1) is at most \(R/\alpha\) and \(|L|\le 4R/\lambda^2\) follows with \(\alpha=\lambda/2\). For binary \(L\) take \(\lambda=\delta-\eta\) in this last bound.

No argument here finds adaptive enclosures with either hole budget for an arbitrary corner-free set. The cyclic bound also leaves the general large elementary rank case open at a constant-relative hole budget, because the number of possible intersection directions can grow very quickly. The stronger aggregate budget \(\eta=O(\delta^2)\) handles all ranks by genuine simultaneous completion.
