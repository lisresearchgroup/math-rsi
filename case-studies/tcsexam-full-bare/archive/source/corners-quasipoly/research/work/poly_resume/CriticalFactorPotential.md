# A product-norm potential with a compatible Rényi increment

Let \(G\) be finite abelian of order \(n\), and let \(A\) be a nonempty subset of its additive plane. For \(3/2<r<2\), define
\[
 F_r(A)=\max_{a_X,a_Y,a_Z}
  n^{3/r-2}\sum_{(x,y)\in A}
              [a_X(x)a_Y(y)a_Z(x+y)]^{1/r},
]
where each \(a_i\) is a probability on its role. Thus this normalization is the product of the three ordinary role norms, rather than the norm on the additive plane. Uniform inputs give \(F_r(A)\ge\delta=|A|/n^2\). Compactness gives a maximizer with positive value. Write \(M\) for the associated tilt on \(A\), whose atom is the summand divided by the maximum.

For each positive factor vertex, multiply the factor by \(e^t\) and renormalize. The logarithmic derivative at \(t=0\) is \((M_i(v)-a_i(v))/r\), hence it vanishes. On a zero factor row both measures vanish. Thus the normalized factors equal the actual tilt marginals. Given any product restriction \(B\), normalization of the restricted factors yields
\[
 M(B)\le\prod_i M_i(B_i)^{1/r}.
\tag{1}
\]
Each pair determines the third under \(M\). Let \(a_i^*=D(M_i\|U_G)\) and let \(I_{ij}\) denote pairwise mutual information. Taking log of the tilt identity and averaging gives
\[
 -\log F_r(A)=\tfrac13\sum_{i<j} I_{ij}
              +(2/3-1/r)\sum_i a_i^*.
\tag{2}
\]
In particular the first sum is at most \(3\log(1/\delta)\), and each marginal deficit is controlled when \(r-3/2\) is inverse-polynomial in the input log deficit.

## Compatible subgroup gain

Let \(H\le G\) have index \(K\). Denote the quotient marginals of \(M\) by \(v_i\) and take \(s=3/(2r)<1\). Then one compatible pair of \(H\)-cosets, with the corresponding sum coset, has translated child \(A_B\subseteq H^2\) with
\[
 \log F_r(A_B)-\log F_r(A)
 \ge \frac23(1-s)\sum_i D_s(v_i\|U_{G/H}),
\tag{3}
\]
where \(D_s(v\|u)=(s-1)^{-1}\log\sum v^s u^{1-s}\) is Rényi divergence.

Indeed use the three factors conditioned to the three quotient locations. The child objective is at least \(K^{2-3/r}F_r(A) M(B)/\prod_i v_i(B_i)^{1/r}\). The compatible cells partition \(M\). Put \(u_i(j)=v_i(j)^{1/r}\). On the quotient,
\[
 \sum_{j,k}u_X(j)u_Y(k)u_Z(j+k)
 \le\prod_i\Big(\sum_j u_i(j)^{3/2}\Big)^{2/3}.
\]
Apply Hölder to the product of the three pair functions \((u_i^{3/2}u_j^{3/2})^{1/3}\), using independence of each pair under quotient counting measure. Substituting \(s\) into the product gives \(K^{2-3/r}\exp[-\tfrac23(1-s)\sum_iD_s(v_i\|U)]\). Compare this to \(\sum_B M(B)=1\) to obtain (3). This removes the quotient loss in the corresponding product-norm discussion in [WeightedLocality.md](../WeightedLocality.md) by taking \(r\) above its critical value. In particular one can iteratively rule out a positive fixed quotient Rényi deficit on bounded-codimension subgroups at cost polynomial in the log deficit and the inverse distance to the critical value.

## A necessary graph comparison

Let \(K_{ij}=dM_{ij}/d(M_i\otimes M_j)\) on its positive support. If \(A\) is corner-free, the tripartite graph with these pair supports has exactly its designated additive triangles. Each pair atom of \(M_{ij}\) then equals the atom of the unique additive triangle containing it. Thus, putting \(c=n^{3/r-2}/F_r(A)\),
\[
 \mathbb E_{M_X\otimes M_Y\otimes M_Z}
       K_{XY}K_{XZ}K_{YZ}
 = \sum_{p\in\operatorname{supp}M}
       \frac{M(p)^3}{\prod_iM_i(p_i)}
 = c^r\sum_p M(p)^{3-r}
 \le n^{3-2r}\delta^{-r}.
\tag{4}
\]
The zero-step graph triangle density can therefore be extremely small even after the quotient Rényi increments. A lower triangle count at the required quantitative scale needs a further use of compatible arithmetic structure. For fixed \(r>3/2\), generic hypercontractivity (1) alone cannot give a positive lower count independent of \(n\): apply this same optimization to the actual quasipolynomial-density corner-free examples in [AMBIENT_OBSTRUCTION.md](../structure/AMBIENT_OBSTRUCTION.md), and (4) tends to zero. Allowing the distance to the critical value to shrink with the density deficit leaves a different, still open, quantitative problem.
