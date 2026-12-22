# A density bound from approximate phase partitions

Let \(G\) be a finite abelian group of order \(n\), and let \(A\subseteq G^2\) be corner-free of density \(\delta>0\). Write \(X_s=\{x:(x,s-x)\in A\}\). Fix up to \(D\) partitions of the first role, each formed by jointly quantizing up to \(k\ge1\) character phases, using at most \(M\ge1\) equal arcs per character. The arcs may have arbitrary origins. Assign one partition to each color \(s\) and write \(p_s(x)\) for the density of \(X_s\) in the assigned cell containing \(x\). Define

\[
 e=\mathbb E_{x,s}\big|1_{X_s}(x)-p_s(x)\big|^2,
 \qquad \lambda=\delta-4e.
\]

If \(\lambda>0\), then

\[
 n\ \le\ \frac{2D}{\lambda}\left\lceil\frac{64kM}{\lambda}\right\rceil^k .
\tag{1}
\]

The same bound holds if each fiber has an enclosure that is a union of cells of its assigned partition, with \(\lambda=\delta-\zeta-3\eta>0\), where \(\zeta\) is the total normalized occupied mass outside the enclosures and \(\eta\) is the total normalized unoccupied mass inside. The partitions and the approximations are hypotheses.

## A row-cell packing proof

Retain only points in cells where the fiber density exceeds \(3/4\). The mass lost is at most \(4e\): on a cell of density \(p\le3/4\), the squared error summed over that cell is \(p(1-p)\) times its size, at least one fourth the occupied mass. In the enclosure version, first discard points outside their enclosures. Dropping the enclosed cells of density at most \(3/4\) costs at most three times their total holes. Either version retains at least \(\lambda n^2\) points.

Set \(d=\lambda/(64kM)\). For one assigned partition, call a first coordinate bad if some character of image order at least \(1/d\) places it within circular distance \(d\) of an arc endpoint. For a character of image order \(r\), each phase in the equally spaced image has the same number of preimages. An interval of length \(2d\) contains at most \(2dr+1\) such phases. If \(r\ge1/d\), the proportion of bad first coordinates charged to that character is therefore at most \(3Md\). If \(r<1/d\), then every shift of phase norm at most \(d\) belongs to its kernel. Thus each partition has at most \(3kMd n\) bad first coordinates, and every good first coordinate stays in its cell under any shift of phase norm at most \(d\) for all the characters of that partition.

For each partition discard its cells more than one quarter bad, including equality. The union of these cells in one partition has size at most \(12kMd n\). The sets of colors assigned to different partitions are disjoint, so the total cost across colors is at most \(12kMd n^2\le\lambda n^2/4\). A retained cell for a color now has fiber occupancy greater than \(3/4\). It also has fewer than one quarter bad first coordinates.

For each partition, divide the colors into phase cells using the same characters but with \(\lceil1/d\rceil\) equal arcs per character. Two distinct colors \(s,t\) from one such color cell differ by a nonzero \(g=s-t\) whose phase norms are at most \(d\). If both colors survive in the same first-coordinate cell \(Q\), less than a quarter of \(Q\) can shift outside \(Q\) by \(g\), and each of \(x\notin X_t\), \(x\notin X_s\), and \(x+g\in Q\setminus X_s\) excludes less than a quarter of \(Q\). A remaining \(x\) has \(x\in X_t\cap X_s\) and \(x+g\in X_s\), giving a corner. Hence there is at most one retained color in any pair of phase cells, one for first coordinates and one for colors, within a fixed partition class.

One partition class therefore contributes at most \(n\lceil1/d\rceil^k\) retained points, by summing the first-coordinate cell sizes over each color cell. Compare the sum over classes with the retained mass at least \(3\lambda n^2/4\) to obtain (1).

## A constant-relative Fourier criterion

For one list \(\Lambda\) of \(k\) characters, write \(W_\chi=\mathbb E_s|\widehat{1_{X_s}}(\chi)|^2\) in normalized conventions. If

\[
 \sum_{\chi\notin\Lambda}W_\chi\le\delta/16,
\tag{2}
\]

then

\[
 \log n\le O\big((k+1)(1+\log(k+1)+\log(1/\delta))\big).
\tag{3}
\]

The case \(k=0\) is excluded by Parseval and \(\delta>0\). For \(k\ge1\) quantize each phase into \(M=\lceil 64\sqrt{k}\rceil\) equal arcs. The phase-center function \(q_\chi\) differs pointwise from \(\chi\) by at most \(2\pi/M\). The Fourier approximation \(\sum_{\chi\in\Lambda}\widehat{1_{X_s}}(\chi)\chi\) has squared error at most \(\delta/16\) averaged over \(s\). Replacing its characters by their phase-center functions adds squared error at most

\[
 (2\pi/M)^2 k \sum_{\chi\in\Lambda}W_\chi < \delta/100
\]

by Cauchy--Schwarz and Parseval. The triangle inequality in \(L^2\) bounds the norm of the combined error by \((1/4+1/10)\sqrt\delta\). Conditional expectation onto the common phase partition minimizes squared error, so its actual error \(e\) is below \(\delta/8\). Apply (1) with \(D=1\) and \(\lambda\ge\delta/2\) to obtain (3).

This only requires constant-relative residual Fourier energy, improving the \(\delta^2\) scale of the earlier boundary argument at the cost of \(\log(k+1)\) in (3). Corner-freeness has not been shown to provide (2) for \(k\) bounded by a polynomial of degree below 600 in the logarithmic density deficit. [Boundary criterion](WeightedBoundaries.md)

## Adaptive partition classes measured by entropy

The multiplicative factor \(D\) can be replaced by the entropy of the assigned partition. With the same hypotheses and \(Q_0=\lceil64kM/\lambda\rceil\), let \(J\) be the class of the color for a uniform occupied point of \(A\). Let \(R\) be the event that the point survives both discards in the proof, and let \(\rho=\Pr(R)\ge3\lambda/(4\delta)\). Then

\[
 \log n\le k\log Q_0+\log(1/(\rho\delta))+H(J)/\rho.
\tag{4}
\]

Indeed the retained points are still uniform conditional on survival. In each partition class their cardinality is at most \(nQ_0^k\). Thus the entropy of the retained point is at most \(H(J\mid R=1)+\log n+k\log Q_0\). It also equals \(\log(\rho\delta n^2)\), and \(\rho H(J\mid R=1)\le H(J)\).

One can use class-specific numbers of characters \(k_j\) and bins \(M_j\) by setting \(d_j=\lambda/(64\max(1,k_j)M_j)\) separately in each class. The total boundary discard is still at most \(\lambda n^2/4\). The term \(k\log Q_0\) in (4) is then replaced by \(\mathbb E[k_J\log\lceil1/d_J\rceil\mid R=1]\). The occupied-law entropy and this average can be more economical than counting all possible partitions. This refinement was independently derived and checked in the [native scoped review](../../reviews/bridge_zero_review.md).
