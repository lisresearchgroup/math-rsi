# A lower reference codegree on most weighted bases

Let \(G=\mathbb F_p^r\), \(n=|G|\), \(U\) uniform on the additive plane, and \(S\) a positive product law with density \(f\) relative to \(U\). Let \(M\) be any base law with \(D(M\|U),D(M\|S)\le J\), and write \(\mu_i\) for its marginals. Assume \(S_i\ll\mu_i\), as holds when the marginals agree or in the [interpolated potential](InterpolatedPotential.md). For \(k=\lceil10000(J+1)\rceil\le r\), let \(s_{ij}\) be the \(S\)-pair densities against \(\mu_i\otimes\mu_j\).

On a set of \(M\)-mass at least \(9/10\) the reference codegree obeys
\[
 C_S(x,y)=\mathbb E_{z'\sim\mu_Z}s_{XZ}(x,z')s_{YZ}(y,z')
 \ge \tfrac14 e^{-4B}p^{-2k},
 \qquad B=100(J+1).
\tag{1}
\]
The conclusion does not require simple graph moments of the reference. It provides a lower codegree of quasipolynomial scale, not an estimate near one.

## Enough favorable shifts

Call a shift at a base favorable if
\[
 f(x+d,y) f(x,y+d)\ge f(x,y)^2.
\]
For any \(k\)-subspace \(H\), the normalized number of bases with no favorable nonzero shift in \(H\) is at most \(4e^{-k/50}\). This is the [weighted isolated-base rank bound](../resume_newbridge/ProductRankHoles.md): the logarithm of the product of arm scores replaces the designated total by the same three weights \(h_X,h_Y,2h_Z\) on shifted vertices. Strict inequality at all alternate representations allows isolation by weighted row pivots. The bound applies in each compatible \(H^2\) slice.

Relative entropy of \(M\) against \(U\) bounds its mass on this exceptional event by
\((J+\log2)/(k/50-\log4)<1/100\). Average over a uniform \(H\). For all but at most \(1/50\) of its \(M\)-mass, a base has probability at least one half of finding a favorable nonzero shift inside that random \(H\). If a base has \(m\) favorable nonzero shifts, a union bound makes this probability at most \(m(p^k-1)/(p^r-1)\). Hence on those bases \(m\ge n/(2p^k)\).

## Control by base entropy and marginal atom sizes

The event \(f<e^{-B}\) has \(S\)-mass at most \(e^{-B}\), so its \(M\)-mass is at most \((J+\log2)/B<1/80\). For each of the first two roles, the event \(n\mu_i>e^B\) has uniform mass at most \(e^{-B}\). The same entropy estimate applies because \(D(\mu_i\|U_G)\le D(M\|U)\). Combining all exclusions leaves the claimed mass.

Each favorable shift gives a distinct \(z'=x+y+d\) with two positive \(S\) arm atoms whose product is at least \(n^{-4}e^{-2B}\). Their contribution to the reference codegree is this product divided by \(\mu_X(x)\mu_Y(y)\mu_Z(z')\). Both first-role atoms are at most \(e^B/n\). Summing over the \(m\) distinct third vertices, Cauchy–Schwarz and \(\sum \mu_Z(z')\le1\) give \(\sum 1/\mu_Z(z')\ge m^2\). Therefore the codegree is at least \(e^{-4B}m^2/n^2\), proving (1).

On the same bases the actual pair kernels of an exact corner-free tilt have only the designated additive common neighbor. Thus there is a concrete overlap deficit relative to \(S\) even without reference simple moments. A compatibility argument must still amplify this small relative codegree into a useful common rectangle or scalar objective gain. In cyclic short arcs, the strict favorable-shift count is false for general real product scores: the quadratic score proportional to \(-(x-y)^2\) strictly loses under the two-arm average at every nonzero feasible step. A cyclic route would have to allow a quantitative score slack or exploit more of the reference law. [Cyclic score identity](../bridge_root/CyclicTransportRigidity.md)
