# Additive relation closure and corner-free obstructions

Write \(r(x,y,z)=e_x+e_y-e_z\) with distinct role basis vectors. Every rolewise tag assignment preserving additivity on \(A\) annihilates the integer span of its designated relations. It cannot remove a hole whose relation belongs to this span.

In \(\mathbb F_2^3\), denote vectors by binary integers and take \(A=\{(1,0),(1,4),(2,0),(2,7),(6,7)\}\). The only repeated colors are 1 and 5. For each, its crossed pairs have color 6 and are absent, so \(A\) is corner-free. The arithmetic hull contains the hole \((6,4)\) of color 2, and the exact integer identity is
\[
 r(6,4,2)=r(6,7,1)-r(2,7,5)+r(2,0,2)-r(1,0,1)+r(1,4,5).
\]
This shows that arbitrary abelian tags preserving all designated equations cannot eliminate that hole. A binary finite probe (`closure_probe.py`) found the configuration. The integer identity verifies the stronger property independently.

## Full linear relation span in sparse binary corner-free sets

For all sufficiently large \(d\), there is a corner-free \(A\subset(\mathbb F_2^d)^2\) of size \(\Theta(2^d d)\) such that any binary role functions \(\phi,\psi,\chi\) satisfying \(\phi(x)+\psi(y)=\chi(x+y)\) on \(A\) satisfy it on the full grid. Consequently the binary span of the designated relations for \(A\) is the full arithmetic span.

Put \(n=2^d\), sample each point of the grid independently at rate \(q=C\log n/n\), and use sufficiently large absolute \(C\). A full-grid solution consists of one common linear form plus constants on the three roles with compatible sum. This follows by taking \(x=0\), \(y=0\) in the equations and then using additivity. There are \(4n\) such solutions. For an assignment \(F\) let \(t\) be its minimum total Hamming distance to one of them and \(V\) its full-grid number of violated equations. If \(1\le t\le n/4\), then \(V\ge tn/2\): each changed vertex appears in \(n\) equations, each pair of changed vertices from distinct roles appears together in one, and parity of the number of changes in a triple is at least that number minus twice its pair count.

If \(t>n/4\), then \(V>n^2/100\). For an assignment with fraction \(\epsilon\le 1/100\) violations, use signs \(f=(-1)^\phi,g=(-1)^\psi,h=(-1)^\chi\). The identity \(1-2\epsilon=\sum_\xi\widehat f(\xi)\widehat g(\xi)\widehat h(\xi)\) and Cauchy--Schwarz imply each function has a Fourier peak of magnitude at least \(1-2\epsilon\). Its other coefficients have squared sum at most \(4\epsilon\). If two peaks differ, split the identity at the first peak and bound the contribution there by \(2\sqrt\epsilon\) using the second function. Cauchy--Schwarz bounds the rest by \(2\sqrt\epsilon\). This contradicts \(1-2\epsilon>4\sqrt\epsilon\). All three peaks are at the same character with signs of positive product, since the remainder has magnitude at most \(2\sqrt\epsilon\). Those signed characters are a full-grid solution of distance at most \(3\epsilon n\).

For \(t\le n/4\), sampled violations have mean at least \(Ct\log n/2\). The probability that this count is at most \(t\) is at most \(\exp(-Ct\log n/16)\) by Chernoff for large \(n\). Union bound over \(4n(3n)^t\) assignments at distance \(t\). For \(t>n/4\), the mean is at least \(Cn\log n/100\), while \(t\le3n\). The same bound defeats the \(2^{3n}\) possibilities. Thus all non-full assignments have more than \(t\) sampled violations with probability tending to one.

With high probability, distinct unordered corners present in the sample share no vertex in any one of the three roles. There are \(O(n^3)\) corner triples and \(O(n^2)\) corner incidences per prescribed role vertex. For pairs with disjoint point sets and a shared role vertex the count is \(O(n^5)\), with inclusion probability \(q^6\). For pairs sharing one point it is \(O(n^4)\), since a point is in \(O(n)\) corners, and the probability is \(q^5\). For pairs sharing two points it is \(O(n^3)\), since a pair of points is in \(O(1)\) corners, and the probability is \(q^4\). All three expectations tend to zero. The expected total number of corners is \(O((\log n)^3)\), so the pruning deletes \(o(n\log n)\) points with high probability.

Delete one point from each sampled corner. At most one deletion is incident to each role vertex. Every violated equation of \(F\) touches a role vertex where \(F\) differs from a nearest full-grid solution. Hence at most \(t\) of its violations were deleted and at least one remains. The size statement follows from the binomial size concentration and the bound on deletions. Orthogonal complements of the two binary spans are now equal, which proves equality of the spans.

The resulting density is \(\Theta(d/2^d)\). It does not address possible high-rank, low-deficit inputs. The five-point identity gives an unconditional obstruction to universal exact elimination of forced holes by tags.
