# Actual corner-free sets separated from every scaled full hull

The product with a diagonal from [PairCompletion.md](PairCompletion.md) also gives a quantitative obstruction to acquiring the template used by [ConditionalCutStability.md](ConditionalCutStability.md) on the raw input. No external results are needed.

Let \(B\subseteq H^2\) be any nonempty corner-free set of density \(\beta\). Let \(K\) be an odd-order abelian group of order \(m\ge\max(5,\beta^{-1})\), and put \(G=H\times K\), \(D=\{(u,u):u\in K\}\), and \(A=B\times D\subseteq G^2\). This is corner-free of density \(\delta=\beta/m\). For every full arithmetic hull
\[
 S=\{(x,y):x\in X,\ y\in Y,\ x+y\in Z\}
\]
on \(G\) and every \(0<\rho\le1\), the maximum \(\varepsilon\) of the three global pair cut norms of \(g_{i,A}-\rho g_{i,S}\), normalized by \(|G|^2\), is strictly greater than \(\delta/20\). There is no assumption about the hull's size or containment of \(A\).

## Role masks and tag separation

Suppose \(\varepsilon\le\delta/20\). In each role \(i\), take a pair cut with one side the complement of the corresponding mask \(X,Y,Z\) and the other side its whole role. The hull has zero mass on this cut, and every point contributes one projected edge. Thus each masked-out role has probability at most \(\varepsilon/\delta\) under a uniform point of \(A\).

Now choose \((x,y)\) uniformly from \(B\) and choose \(u,v\) independently uniformly from \(K\), giving a point of \(B\times K^2\). Its three marginal role laws agree individually with those of a uniform point of \(A\). In the first two roles the tag \(u\) or \(v\) is uniform, and in the third role \(u+v\) is uniform just as \(2u\) is uniform for \(A\). In all cases the tag is independent of the role from \(B\). A union bound shows that at least proportion \(1-3\varepsilon/\delta\) of \(B\times K^2\) lies in the hull. Write \(\sigma_{\rm off}\) for the normalized mass of \(S\) where the two tags differ. It follows that
\[
 \sigma_{\rm off}\ \ge\ \beta(1-3\varepsilon/\delta-1/m)\ \ge\ 3\beta/5.
 \tag{1}
\]

For any partition of the tags into \(L\) and \(K\setminus L\), the pair cut \((H\times L)\times(H\times(K\setminus L))\) in the first two roles has no \(A\) mass. The scaled \(S\) mass there is at most \(\varepsilon\). Choosing \(L\) by independent fair coins and averaging captures one quarter of every off-diagonal tag pair. Therefore
\[
 \rho \sigma_{\rm off}\le4\varepsilon.
 \tag{2}
\]
The cut using both whole roles has scaled \(S\) mass at least \(\delta-\varepsilon\). Thus the scaled \(S\) mass on the tag diagonal is at least \(\delta-5\varepsilon\ge3\delta/4\). The unscaled diagonal mass is at most \(1/m\), which gives \(\rho\ge3\beta/4\). By (1), \(\rho\sigma_{\rm off}\ge9\beta^2/20\). But (2) gives \(\rho\sigma_{\rm off}\le\delta/5=\beta/(5m)\le\beta^2/5\). This is a contradiction.

## Scope of the obstruction

Take \(B\) from the [carry-free norm construction](../structure/AMBIENT_OBSTRUCTION.md) on a cyclic group of power-of-two order \(N\). An odd cyclic \(K\) has coprime order to \(N\), so \(G\) is still cyclic. Since \(\beta\ge\exp(-C\sqrt{\log N})\), choose odd \(m\) of order \(\exp((C+1)\sqrt{\log N})\). Then \(\delta\ge\exp(-C'\sqrt{\log|G|})\) and the separation is linear in \(\delta\). For cyclic \(G\) the cut metric on \(H=G\) in the compatible-slice criterion is exactly the global one used here. This rejects a premise that seeks scaled hull approximation uniformly on the raw original input. These constructed examples are consistent with the official density bound. One may still seek a preliminary compatible restriction that conditions away the offending tags, or a different template.

## Prime cyclic obstruction with no nontrivial subgroup

The same cut obstruction exists in every sufficiently large prime cyclic group. Let \(p\) be prime, \(B\subseteq(\mathbb Z/N)^2\) a corner-free set of density \(\beta>0\), and use the canonical representatives \(x_0,y_0\in[0,N-1]\) for pairs in \(B\). Let \(R=4N\) and let \(m\ge10\) be even with \(Rm\le p/16\) and \(m\beta\ge1\). Set
\[
 I_u=[Ru,Ru+N-1]\subset \mathbb Z/p,\qquad 0\le u<m,
\]
and define \(A\subseteq(\mathbb Z/p)^2\) by the points \((x_0+Ru,y_0+Ru)\) with \((x_0,y_0)\in B\). Write \(I\) for the union of the \(I_u\) and \(\delta=m\beta N^2/p^2\). The set \(A\) is corner-free. In any proposed corner the common horizontal and vertical coordinates make all three points lie in the same tag block, since the bands \(I_u\) are disjoint and every point has equal tags. The two integer increments then have magnitudes less than \(N\), hence equality modulo \(p\) implies equality as integers. If the increment is nonzero it stays nonzero modulo \(N\), contradicting the choice of \(B\).

Suppose some \(0<\rho\le1\) and full hull \(S\) have maximum pair cut discrepancy \(\varepsilon\le\delta/100\) from \(A\). The prior mask-complement test again gives probability at most \(\varepsilon/\delta\) in each absent mask under the role law of \(A\). Compare with the auxiliary law of \((x_0+Ru,y_0+Rv)\), where \((x_0,y_0)\) is uniform in \(B\) and \(u,v\) are independent uniform in \(\{0,\dots,m-1\}\) conditioned on equal parity. Its first two role laws agree with those of \(A\) because \(m\) is even. In the third role, the color is \(x_0+y_0+2Rw\) with \(w=(u+v)/2\). The law of \(w\) is bounded pointwise by \(2/m\), since at most \(m\) ordered pairs have any specified sum and there are exactly \(m^2/2\) eligible pairs. Thus the third role is dominated by twice that of \(A\), which uses uniform \(w\). All the displayed coordinates and sums are below \(p\). The auxiliary law assigns mass at least \(1-4\varepsilon/\delta\) to \(S\), and the diagonal-tag event has probability \(2/m\) in this law. It is uniform on \(|B|m^2/2\) points. The normalized mass \(\sigma_{\rm off}\) of \(S\) inside distinct tag blocks therefore satisfies
\[
 \sigma_{\rm off}\ \ge\ \frac{m\delta}{2}
       \left(1-\frac{4\varepsilon}{\delta}-\frac2m\right)
 \ \ge\ \frac{3m\delta}{8}.
 \tag{3}
\]

In the first-two-roles graph, the cuts \(I^{\rm c}\times G\) and \(G\times I^{\rm c}\) have no \(A\) points. The scaled hull mass outside \(I\times I\) is therefore at most \(2\varepsilon\). A random bipartition of the \(m\) tags gives \(\rho\sigma_{\rm off}\le4\varepsilon\) as before. By the total-mass cut the scaled hull mass in the \(m\) diagonal-tag blocks is at least \(\delta-7\varepsilon\ge 9\delta/10\). The combined capacity of those blocks is \(mN^2/p^2=\delta/\beta\), so \(\rho\ge9\beta/10\). Now (3) gives \(\rho\sigma_{\rm off}\ge27\beta m\delta/80\ge27\delta/80\), a contradiction.

For explicit parameters take \(N_r=2^{r^2+3r}\) from the carry-free norm construction, whose density satisfies \(\beta_r\ge e^{-C_1r}\). Fix a constant \(L>C_1+2\). For a sufficiently large prime \(p\), choose \(r\) maximal with \(128N_r e^{Lr}\le p\), and let \(m=2\lfloor p/(32R)\rfloor\) with \(R=4N_r\). Then \(Rm\le p/16\). Maximality gives \(p/N_r\le128(N_{r+1}/N_r)e^{L(r+1)}=e^{O(r)}\), while the defining inequality gives \(p/N_r\ge128e^{Lr}\). Hence \(m\asymp p/N_r\), \(m\beta_r\ge1\) for large \(r\), and \(\log p=\Theta(r^2)\). The resulting corner-free \(A\) has density at least \(\exp(-C_2\sqrt{\log p})\). Every scaled full arithmetic hull is separated from it by more than \(\delta/100\) in some pair cut. No subgroup restriction can remove this premise failure while preserving a nontrivial ambient group, although localization to other compatible regions is possible in principle.
