# Removing a high marginal tail on a compatible binary slice

Let \(G=\mathbf F_2^d\), \(n=|G|\), and \(A\subseteq G^2\) be
nonempty. Write its points as triples \(x_1+x_2+x_3=0\). Use the
product-norm potential
\[
 F=F_r(A)=\max_{a_1,a_2,a_3} n^{-\gamma}
       \sum_{p\in A}\prod_i a_i(p_i)^{1/r},
 \qquad 3/2<r<2,\quad \gamma=2-3/r,
\]
where the factors are probabilities. Use maximizing factors and
let \(M\) be the resulting tilt, with atoms
\(M(p)=n^{-\gamma}F^{-1}\prod_i a_i(p_i)^{1/r}\). Let \(L=-\log F\)
and \(0<\tau<1\). Define
\[
 R=(3L+\log(12/\tau))/\gamma,\quad Q=\log(12/\tau),\quad
 W=\log(2/\tau)+3\log(\lceil R+Q\rceil+2).
\]
There is an absolute \(C\) such that, if for some role
\[
 a_i\{v:\log(na_i(v))\ge b\}\ge\tau,
\]
there is a subspace \(H\) and a compatible coset restriction
\(A_B\subseteq H^2\), after translation, satisfying
\[
 \begin{split}
 \log[G:H] &\le C\big((1+L+W)/\gamma+(1+L+W)^4\big),\\
 \log F_r(A_B)-\log F &\ge
 2\gamma b-L-2W-C(1+\gamma(L+W)).
 \end{split}
\]
The child is obtained by restricting the original two coordinates to
a pair of \(H\)-cosets, so corner-freeness is inherited whenever it
holds for \(A\).

## Optimizer estimates

Variation of each positive factor coordinate and renormalization
shows \(a_i=M_i\). Indeed the logarithmic derivative after multiplying
\(a_i(v)\) by \(e^t\) and normalizing, at \(t=0\), is
\((M_i(v)-a_i(v))/r\). Both measures vanish where the factor vanishes.
Write \(s=3/(2r)\). For nonnegative functions \(u_i\) on any finite
abelian group, Hölder on the three pair functions gives
\[
 \sum_{x_1+x_2+x_3=0}\prod_i u_i(x_i)
 \le\prod_i\bigg(\sum_{x_i}u_i(x_i)^{3/2}\bigg)^{2/3}.
\tag{1}
\]
In detail, the integrand factors into the three terms
\((u_i(x_i)^{3/2}u_j(x_j)^{3/2})^{1/3}\). Each pair of coordinates is
free and determines the third. Applying this to \(u_i=a_i^{1/r}\)
and using \(\sum a_i^s\le n^{1-s}\) gives \(F\le1\). Uniform
factors give \(F\ge|A|/n^2\).

For a set \(D\) in one role, put \(m=a_i(D)\). Since
\(\sum_D a_i^s\le |D|^{1-s}m^s\), (1) gives
\[
 m\le F^{-1}(|D|/n)^{\gamma/3}m^{1/r}.
\]
If \(D=\{v:na_i(v)\ge e^u\}\), then \(|D|/n\le e^{-u}m\).
For positive \(m\) the preceding inequality gives
\(m\le e^{3L-\gamma u}\), and the bound also holds for zero \(m\).
The lower tail \(a_i\{v:na_i(v)<e^{-u}\}\) is at most \(e^{-u}\)
by summing at most \(n\) atoms. Thus the probability under \(M\) that
some role log likelihood is outside \([-Q,R]\) is at most
\(6(\tau/12)=\tau/2\).

Intersect the given high tail with this three-role truncation and
divide each role log likelihood into bins of width at most one.
Use the extra cut at \(b\) for the specified role. There are at most
\(\lceil R+Q\rceil+2\) bins in each role, so a triple of bins carries
tilt mass \(w\ge e^{-W}\). Let \(N_i\) be the three bin cardinalities,
and \(T\) the number of designated points in this bin triple. The
specified high bin has cardinality at most \(ne^{-b}\). Within each
bin, each factor atom is at most \(e/N_i\). Set
\[
 P=(N_1N_2N_3)^{2/3},\qquad
 \Delta=3/r+L+\log(1/w).
\]
The tilt formula gives
\[
 e^{-\Delta}\le (T/P)\prod_i (N_i/n)^{\gamma/3}.
\tag{2}
\]
The count \(T\) is at most each of the three pair cardinality products.
In particular \(T/P\le1\), \(N_i\ge n e^{-3\Delta/\gamma}\), and
\(\max_i N_i/\min_i N_i\le e^{3\Delta}\). For the ratio bound, with
ordered cardinalities \(N_-\le N_0\le N_+\), use
\(T/P\le (N_-N_0/N_+^2)^{1/3}\le (N_-/N_+)^{1/3}\).

Choose the two smallest bins as graph roles, relabel them \(X,Y\),
and call the other bin \(Z\). The graph consists of the \(T\)
designated edges, with edge sums in \(Z\). Its density
\(\rho=T/(|X||Y|)\) satisfies
\[
 \rho\ge T/P\ge e^{-\Delta},\qquad
 \rho\ge\exp(-\Delta+\gamma b-3\gamma\Delta).
\tag{3}
\]
The second inequality uses (2) and the fact that all three bins have
size at most \(ne^{-b+3\Delta}\).

## Dense graph extraction

For any graph of density \(\rho>0\) between \(X,Y\) with edge sums in
\(Z\), there are \(X'\subseteq X\), \(Y'\subseteq Y\) such that both
have size at least \(\rho/4\) times their original size, the subgraph
retains at least \(\rho/16\) of the original edges, and
\[
 |X'+Y'|\le24576\,\rho^{-5}|Z|^3/(|X||Y|).
\tag{4}
\]
To see this, denote \(n_1=|X|\), \(n_2=|Y|\), and delete left vertices
of degree less than \(\rho n_2/2\). At least
\(\rho n_1n_2/2\) edges remain. For uniform \(y\in Y\), let
\(U=N(y)\) in the pruned graph. Then \(\mathbb E|U|^2\ge
\rho^2n_1^2/4\). Call a left ordered pair bad if it has fewer than
\(\rho^3n_2/512\) common neighbors. The expected number \(B(U)\)
of its bad pairs in \(U^2\) is at most \(\rho^3n_1^2/512\).
Consequently some \(U\) satisfies
\[
 |U|^2-(64/\rho)B(U)\ge\rho^2n_1^2/8.
\]
It has size at least \(\rho n_1/3\) and
\(B(U)\le\rho|U|^2/64\). Delete the vertices with more than
\(\rho|U|/8\) bad partners in \(U\) to obtain \(X'\) with
\(|X'|\ge7|U|/8\). Let \(Y'\) be the right vertices with at least
\(\rho|X'|/4\) neighbors in \(X'\). There are at least
\(\rho|X'|n_2/4\) edges between \(X',Y'\), since every left vertex
in \(X'\) has degree at least \(\rho n_2/2\). This proves the size
and retained-edge assertions.

For every \(x\in X'\) and \(y\in Y'\), at least
\(\rho|U|/16\) neighbors \(x'\in X'\) of \(y\) are good partners of
\(x\). Each such \(x'\) has at least \(\rho^3n_2/512\) common
neighbors \(y'\) with \(x\). The length-three walks
\(x,y',x',y\) give at least
\(\rho^5n_1n_2/24576\) distinct triples of labels
\((x+y',x'+y',x'+y)\) in \(Z^3\). For fixed endpoints the first and
third labels recover the middle vertices. The sum of the three labels
is \(x+y\). Choose one pair of endpoints for each element of
\(X'+Y'\). The associated triples are then disjoint across distinct
sums, proving (4).

## Common cosets and the gain

Return to the selected bins. Set \(D=X'\cup Y'\). Equations (3) and
(4), the size lower bounds, and the comparability of the three bins
give size ratio and doubling estimates in terms of \(\Delta\).
In detail, with \(N_-\) the smallest bin size, the cross sum in
(4) has size at most \(e^{O(\Delta)}N_-\), and both
\(|X'|,|Y'|\) are at least \(e^{-O(\Delta)}N_-\).
The inequality
\[
 |X'+X'|\,|Y'|\le |X'+Y'|^2
\]
follows by fixing a representation \(z=x+x'\) for each
\(z\in X'+X'\) and injecting
\((z,y)\mapsto(x+y,x'+y)\). Its symmetric form bounds
\(|Y'+Y'|\) too. Hence
\[
 |D+D|\le K|D|,\quad \log(2K)=O(\Delta),\qquad
 |D|\ge n\exp[-O(\Delta/\gamma)],\qquad |D|\le2ne^{-b}.
\]
For the lower bound use \(N_i\ge n e^{-3\Delta/\gamma}\). For the
upper bound both of the two smallest bins have size at most the size
of the specified high bin.

There is a subspace \(H\subseteq4D\) with
\[
 \log[G:H]\le O(\Delta/\gamma+\Delta^4).
\tag{5}
\]
[Relative binary subgroup lemma](RelativeBogolyubov.md)

Put \(D_1=X'\), \(D_2=Y'\), and \(D_3=Z\cap(X'+Y')\) in the
relabelled roles. Let \(w'\) be the tilt mass on their product
restriction. Each original bin varies by a factor at most \(e\), so
tilt atoms vary by a factor at most \(e^{3/r}\) on the original bin
triple. The retained-edge bound gives
\[
 w'\ge(16e^{3/r})^{-1}\rho w.
\tag{6}
\]

Let \(C_i\) be the number of \(H\)-cosets meeting \(D_i\), and
\(m_i=a_i(D_i)\). Since \(D_1,D_2\subseteq D\) and
\(D_3\subseteq 2D\), the sumset bounds in the relative lemma give
\[
 |H|C_i=|D_i+H|\le K^6|D|.
\tag{7}
\]
For each quotient role put \(v_i(c)=a_i(D_i\cap c)\) on an
\(H\)-coset \(c\). For a compatible coset triple \(B\), let
\(M^*(B)\) be the tilt restricted to \(D_1\times D_2\times D_3\)
and to those cosets. Conditioning the maximizing factors on
\(D_i\cap B_i\) and changing ambient size to \(|H|\) gives
\[
 F_r(A_B)\ge F [G:H]^\gamma
       M^*(B)\big/\prod_i v_i(B_i)^{1/r}
\]
whenever the denominator is positive. A zero denominator has
\(M^*(B)=0\). The child takes the full compatible restriction of
\(A\), and the conditioned factors are supported on the indicated
subsets of its roles. Change back to the original roles to translate
the child into \(H^2\).

The sum of \(M^*(B)\) over all compatible cosets is \(w'\). Using
(1) in the quotient and the scalar bound
\(\sum_c v_i(c)^s\le C_i^{1-s}m_i^s\), some child has
\[
 \frac{F_r(A_B)}F\ge
     w'\prod_i m_i^{-1/r}
     \left[\frac{n}{|H|(C_1C_2C_3)^{1/3}}\right]^\gamma.
\tag{8}
\]
In particular the coset count in (7) is charged with exponent
\(\gamma\). Combining (3), (6), (7), (8), and \(m_i\le1\) gives
\[
 \log(F_r(A_B)/F)
 \ge 2\gamma b-L-2\log(1/w)-O(1+\gamma\Delta).
\]
Together with (5) and \(\Delta\le 2+L+W\), this proves the claims.

## Iteration

For fixed \(r,\tau\), use the initial log deficit \(L_0\) in place of
\(L\) in the definitions of \(R,W\), in the codimension bound,
and in the error term for the gain. Any threshold \(b\) making the
resulting lower bound at least one allows localization whenever
some optimizer role has high tail mass at least \(\tau\).
Reoptimization on the selected child increases \(\log F_r\) by
at least one. Since \(F_r\le1\), at most \(L_0\) iterations are
possible. The total log index is at most \(L_0\) times the
displayed bound, and every role of the terminal optimizer has tail
mass below \(\tau\). Discarding all three tails from the terminal
tilt loses at most \(3\tau\) of its mass.

The bound \(e^{3L-\gamma b}\) from (1) already gives a tail estimate
in the original ambient space. The compatible slices provide a
smaller leading threshold when \(\gamma\) is small and
\(W=o(L_0)\). The leading term for the slice threshold is
\(L_0/(2\gamma)\) up to the \(O(\gamma L_0)\) error in the gain.
The argument concerns upper marginals of the maximizing tilt.
