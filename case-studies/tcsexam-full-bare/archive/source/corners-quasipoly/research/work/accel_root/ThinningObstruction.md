# Random thinning eliminates large exact pieces at constant density cost

Let \(G\) be any finite abelian group of order \(n\ge2\), and let \(A\subseteq G^2\) be corner-free. Independently retain every point with probability \(1/2\). The result \(A'\) is corner-free.

Every subgroup of \(G\) has a generating sequence of length at most \(\lfloor\log_2 n\rfloor\), obtained by repeatedly adjoining an element outside the generated subgroup and doubling its order at each step or better. There are at most \((1+\lfloor\log_2 n\rfloor)n^{\lfloor\log_2 n\rfloor}\) subgroups, and at most \(n\) cosets per subgroup. There are \(n\) sum fibers. An exact coset of size at least \(L\) in a prescribed fiber survives with probability at most \(2^{-L}\), including configurations absent from \(A\), which have probability zero. Use
\[
 L=\left\lceil(\lfloor\log_2 n\rfloor+2)\log_2 n
                 +\log_2(1+\lfloor\log_2 n\rfloor)+4\right\rceil .
\]
The union bound shows that the event that any such coset survives has probability at most \(1/16\). For \(|A|\ge32\), the retained size is at least \(|A|/4\) with probability at least \(1-\exp(-|A|/16)\), by the binomial lower-tail Chernoff bound. Both conclusions hold simultaneously with positive probability. If \(|A|<32\), the density bound \(\delta<32/n^2\) already controls \(\log n\) linearly by \(1+\log(1/\delta)\).

In the thinned witness, selecting at most one subgroup coset per fiber retains fewer than \(nL\) points, while the thinned density is at least \(\delta/4\). Thus a universal selection theorem asserting aggregate loss \(R\le\exp(O((1+\log(1/\delta'))^j))\) for every corner-free set of density \(\delta'\), upon application to the thinned witness, would give
\[
 \log n\le \log(1/\delta)+\log4+\log L+
                    O((1+\log(1/\delta))^j).
\]
Here \(\log L=O(\log(2+\log n))\), which can be absorbed into half of \(\log n\) and an absolute constant. For \(j\ge1\) this directly gives the uniform logarithmic threshold of degree \(j\), even before applying the [affine-fiber theorem](AffineFibers.md). In particular, the exponent-300 extraction sufficient for the affine-fiber strategy would already entail the stronger degree-300 threshold for arbitrary inputs. This argument is conditional on that extraction hypothesis and gives no example contradicting the official theorem.

## Binary polynomial certificates

For \(G=\mathbb F_2^d\), the same phenomenon also removes the pointwise certificates in [AffineFibers.md](AffineFibers.md) at degree \(D=\lfloor d/10\rfloor\). A nonzero multilinear polynomial of degree at most \(D\) over \(\mathbb F_2\) is nonzero at at least \(2^{d-D}\) points. To see this by induction, write \(f=g+x_d h\). If \(h=0\), each surviving point of \(g\) yields two. If \(h\ne0\), each point with \(h=1\) gives exactly one surviving value of the last coordinate, and \(\deg h\le D-1\). The constant case starts the induction.

There are \(2^M\) such polynomials, with \(M=\sum_{j\le D}\binom dj\le2^{H_2(1/10)d}\) by the binary entropy bound. For large \(d\), \(M<2^{d-D}/2\), since \(H_2(1/10)<0.9\). The probability that some nonzero degree-\(D\) polynomial is supported in a thinned fiber is bounded by \(2^{d+M-2^{d-D}}\), by counting all fibers and polynomials. Thus at constant density cost a thinned witness can have no low-degree support certificate anywhere. Together with the coset obstruction, this limits any strategy requiring exact pieces or certificates as subsets of the arbitrary original input. The proof does not exclude a transformation which may add points while preserving corner-freeness.

## Simple obstruction to enlargement by coset completion

For \(G=\mathbb F_2^d\), \(d\ge3\), take \(X_0=\{0,e_1,\ldots,e_d\}\) in color zero and one extra point in color \(s=e_1+e_2+e_3\). This is corner-free because nonzero-step arms must share color zero and a base in the other color would require their first-coordinate difference to be \(s\), which is absent from \(X_0-X_0\). A base in color zero would force step zero. Any coset containing \(X_0\) is all of \(G\). Completing this fiber to a coset would therefore create a full fiber together with another occupied color, which forces a corner. The example has low density, but it rules out any unrestricted enlargement to an exact affine-fiber support preserving all input points.
