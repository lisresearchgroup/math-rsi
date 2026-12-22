# Interval enclosures in cyclic groups with relative holes

Let \(G\) be cyclic of order \(n\), and \(A\subseteq G^2\) corner-free of density \(\delta\). Suppose each sum fiber \(X_s\) is contained in \(U_s\), a union of at most \(R\ge1\) cyclic intervals measured in one generator direction. The direction may depend on \(s\), with at most \(D\ge1\) possible generators used in total. A cyclic interval in direction \(g\) has the form \(\{a,a+g,\ldots,a+(l-1)g\}\) with \(0\le l\le n\). Set \(\eta=n^{-2}\sum_s|U_s\setminus X_s|\) and \(\lambda=\delta-3\eta\). If \(\lambda>0\), then
\[
 n\le 2048 DR\lambda^{-2}.
\tag{1}
\]
The loss tolerance is constant relative to \(\delta\), and the statement applies to prime cyclic order, where all proper subgroup cosets are singletons.

## Discard boundary bins and low-occupancy bins

Put \(m=\lfloor \lambda n/(16R)\rfloor\). If \(m<8\), then \(n<128R/\lambda\le2048 DR/\lambda^2\), using \(\lambda\le1\). Otherwise, for each permitted generator separately, partition the first-coordinate circle into contiguous bins of sizes between \(m\) and \(2m\), by dividing into runs of length \(m\) and appending the remainder to the final run. Partition the color circle in that same generator direction into disjoint runs of length at most \(d=\lfloor m/8\rfloor\) with at most \(n/d+1\) runs.

Use the partition for the direction of each fiber. Discard points in first-coordinate bins that are not fully contained in \(U_s\). Each component interval of \(U_s\) partially meets at most two bins, and any bin partly meeting the union must partially meet one of the intervals. This loses at most \(4Rm\) points per color, at most \(\lambda n^2/4\) in total. Also discard points in any remaining bin where \(X_s\) occupies at most three quarters of the bin. An occupied point from such a bin can be charged against at most three times the number of its holes. The total mass lost in this second step is at most \(3\eta n^2\). The retained mass is therefore at least \((3/4)\lambda n^2\).

## The short color difference detects a corner

Fix one direction class, one first-coordinate bin \(Q\), and one color bin. If two distinct colors \(s,t\) from the chosen direction class are retained on \(Q\) and lie in that color bin, then \(h=s-t\) is a nonzero multiple of the chosen generator with a signed coefficient of absolute value less than \(d\). At most \(d\) values of \(x\in Q\) have \(x+h\notin Q\). At most \(|Q|/4\) values miss each of the two memberships \(x\in X_t\) and \(x\in X_s\). At most \(|Q|/4\) further values have \(x+h\in Q\setminus X_s\). Since \(d\le |Q|/8\), their union does not exhaust \(Q\). A remaining first coordinate gives the corner with base in color \(t\) and arms in color \(s\). This proves that only one color survives in a fixed pair of bins within each direction class.

For a fixed direction, summing the capacities \(|Q|\) over the pairs of bins gives at most \(n(n/d+1)\le2n^2/d\) retained points. Across all directions this is at most \(2Dn^2/d\). Here \(m\ge\lambda n/(32R)\) and \(d\ge m/16\), so comparison with \((3/4)\lambda n^2\) proves (1) with room in the numerical constant.

The same result bounds the order of any cyclic subgroup \(L\) if the interval hypothesis holds with the same \(D,R\) in each translated slice \((a+L)\times(b+L)\). The local values of \(\delta-3\eta\) average to the global one, so some slice attains at least the global value. This conditional bound requires the enclosures as part of the input. A way to obtain them at acceptable cost for arbitrary corner-free sets is open.
