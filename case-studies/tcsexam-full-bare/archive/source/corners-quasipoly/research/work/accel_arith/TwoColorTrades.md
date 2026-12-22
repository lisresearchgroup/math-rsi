# Balanced exchanges between sum colors in characteristic two

Let \(G=\mathbb F_2^r\), \(n=2^r\), and \(A\subset G^2\). Write \(X_s=\{x:(x,s-x)\in A\}\). A pair of distinct colors \(s,w\) has a mutual difference if \(d=s+w\) belongs to both \(X_s-X_s\) and \(X_w-X_w\).

If there are no mutual differences, then \(|A|\le 3n^2 e^{-r/512}\). Consequently a corner-free \(A\) above this threshold admits balanced exchanges of four input points at a time, with disjoint inputs covering all but at most \(3n^2 e^{-r/512}\) points. The four outputs of every such exchange are outside \(A\). Each exchange preserves the first-coordinate, second-coordinate and sum multisets individually.

## A low-degree certificate for a fiber difference

Use polynomials over \(\mathbb F_2\) and their evaluations on \(G\). The square-free monomials form a basis of the space of all functions on \(G\). For instance, evaluating at characteristic vectors of subsets gives a unit triangular matrix in any order compatible with subset inclusion. Let \(D=\lfloor17r/32\rfloor\) and let \(t\) be the number of monomials of degree greater than \(D\). For a binomial \(J\sim\operatorname{Bin}(r,1/2)\),
\[
\frac{t}{n}=\Pr(J>D)\le e^{-r/512}.
\]
Indeed, \(J>D\) implies \(J>17r/32\). Exponential Markov with the centered Bernoulli moment bound \(\mathbb E e^{\lambda(J-r/2)}=\cosh(\lambda/2)^r\le e^{r\lambda^2/8}\) gives the stated estimate at \(\lambda=1/8\).

For any set \(X\subseteq G\) with \(|X|>2t\), the subspace of functions supported on \(X\) and represented by degree-\(D\) polynomials has dimension at least \(|X|-t>|X|/2\). The coordinate dot product on \(\mathbb F_2^X\) is nondegenerate. A subspace of dimension greater than \(|X|/2\) cannot be contained in its orthogonal complement, so there are functions \(f,g\) in the subspace with \(\sum_x f(x)g(x)=1\). Define
\[
C_X(d)=\sum_{x\in G} f(x)g(x+d)\qquad\text{in }\mathbb F_2.
\]
This function is 1 at zero and vanishes outside \(X-X\). Every monomial of the formal polynomial \(f(x)g(x+d)\) has total degree at most \(2D\). Under summation over \(x\), it vanishes unless the exponent of every \(x_i\) is positive, since \(1+1=0\) and \(0^e+1^e=1\) for \(e>0\). Thus the polynomial for \(C_X\) in \(d\) has degree at most \(2D-r\le r/16\). Reducing powers of the \(d_i\) to square-free form preserves the function and cannot increase degree. If \(2D<r\), the same argument gives a contradiction to \(C_X(0)=1\), so no such set \(X\) occurs in that case.

## Mutual differences from a rank bound

Let \(S=\{s: |X_s|>2t\}\). The matrix \(T=(C_{X_s}(s+w))_{s,w\in S}\) has rank at most \(R=\sum_{j\le r/16}\binom{r}{j}\), since every row is a degree-\(r/16\) polynomial in \(w\). Its entrywise product with its transpose has rank at most \(R^2\), since two rank factorizations give one rank-one term for each ordered pair of their rank-one terms. This product is the identity if no distinct colors have a mutual difference. Hence \(|S|\le R^2\).

The binomial theorem with parameter \(1/16\) gives \(R\le(17/16)^r16^{r/16}\), so
\[
R^2/n\le \big((17/16)^2/\sqrt{2}\big)^r\le (7/8)^r\le e^{-r/512}.
\]
The light colors contribute at most \(2tn\) points and the heavy ones at most \(R^2n\). This gives the claimed threshold.

## Exchanges and simultaneous packing

Suppose a color \(s\) supplies \(x,x+d\in X_s\) and a color \(w=s+d\) supplies \(u,u+d\in X_w\), with \(d\ne0\). The first pair is the diagonal of the square with corners \((x,y),(x+d,y),(x,y+d),(x+d,y+d)\), where \(y=s-x\). The opposite diagonal has color \(w\). If either of its two points were in the corner-free set, it would be the base of a corner of step \(d\) with the two input points as its arms. Thus both opposite points are holes. The second pair in color \(w\) similarly supplies two holes of color \(s\). Swapping both pairs preserves the two coordinate multisets within each square and restores both color counts after the two swaps. The squares are disjoint, since the squares for a fixed nonzero \(d\) partition \(G^2\), and equal squares would have all four points in \(A\).

Keep removing the four input points from the current subset of \(A\) and record the corresponding outputs. The rank bound supplies an exchange as long as the current size exceeds \(3n^2e^{-r/512}\). Apply corner-freeness of the original \(A\) to see that every output is outside the original set, even though later exchanges use only a subset. This argument also works inside every product cell of a common subgroup \(H\le G\), after translating the cell to \(H^2\).

## Entropy from the output pairs

Let \(P\) be uniform on the nonempty corner-free \(A\), with density \(\delta\). For a subgroup of dimension \(k\), apply the packing independently inside each product cell. The covered mass \(\gamma\) is at least \(1-3e^{-k/512}/\delta\). Put unchanged mass on the uncovered points and move the rest to the outputs, counting repetitions. The resulting law \(Q\) has the same three marginals as \(P\), even conditioned on the cell, and \(Q(A^c)=\gamma\). With Shannon entropy and natural logarithms it satisfies
\[
H(Q)\ge H(P)-\tfrac12\gamma k\log 2.
\]

For a fixed cell and target color \(w\), regard every output pair as an undirected edge on the first coordinates in that color. These edges are distinct. Given its two endpoints \(x,x'\), the direction is \(d=x+x'\), the source color is \(w+d\), and both input points are determined. A duplicate output edge would reuse those inputs. If there are \(e>0\) edges in this cell and color, the covered input distribution has \(2e\) equiprobable points there, since each exchange preserves the color multiset. The conditional output law is the common marginal of a uniformly ordered edge. Its entropy is at least \(\frac12\log(2e)\) by subadditivity of entropy, and \(2e\le 2^k\) by input disjointness. The distributions of cell and color coincide for the covered inputs and outputs. Averaging gives the claimed entropy difference for the covered portions. Adding the unchanged portion contributes the same binary entropy in both cases, as the covered inputs and the outputs are each disjoint from the unchanged portion.

For \(k=\lceil512\log(6/\delta)\rceil\le r\), this gives \(\gamma\ge1/2\). Any maximum-entropy reference with the three marginals of \(P\) has entropy at least \(H(P)+2^{-k/2}/(2e)\). To see this, mix \(P\) and \(Q\) with weights \(1-a,a\). The mutual information between the point and mixture component is at least \(a\gamma\log(1/a)\), since on \(A^c\) the posterior component is certainly \(Q\) and the pointwise posterior relative entropy elsewhere is nonnegative. Thus the mixture increases entropy by at least \(a\gamma(\log(1/a)-k\log 2/2)\). Take \(a=2^{-k/2}/e\). This increase remains exponentially small in the logarithmic density deficit.

## A compulsory entropy loss for these exchanges

There is a corner-free example in which every disjoint-input packing covering a fixed positive fraction necessarily loses entropy linear in the logarithmic density deficit. Let \(F=\mathbb F_{2^j}\) with \(j\) odd, \(m=2^j\), \(G=F^2\), and \(B=\{(a,a^3):a\in F\}\). The set \(B\) is Sidon for pairs of distinct elements. If the first component \(s=a+b\) of a pair sum is nonzero, the second component \(a^3+b^3=s^3+ab s\) determines \(ab\), so the unordered pair is determined by its quadratic polynomial. Define
\[
A=\{(x,y):x,y\in B,\ x\ne y\}\ \cup\ \{(t,t):t\in G\setminus B\}.
\]
At a base of the second type, no nonzero horizontal arm belongs to either part. At a base of the first type, horizontal and vertical arms would both have to be in the first part. Then \(x,x+d,y,y+d\) are in \(B\) and the pairs \(\{x,x+d\}\), \(\{y,y+d\}\) have equal sum. Their equality forces either \(x=y\) or \(x=y+d\), contrary to the base or one arm being off-diagonal. This proves corner-freeness.

Every nonzero color represented in \(A\) comes from one unordered pair of distinct elements of \(B\), so its fiber is precisely \(\{x,y\}\) with unique nonzero difference equal to its own color. Every exchange must therefore involve zero and one nonzero color. Its two output points of color zero are loops on \(B\). The other two are in the nonzero color and are distinct across exchanges with disjoint inputs, because both input points of that nonzero color are used by a single exchange. For a packing of \(q\) exchanges, uniform covered input has entropy \(\log(4q)\). Its output law gives mass \(1/2\) to at most \(m\) loops and mass \(1/2\) uniformly to \(2q\) other points. The entropy loss is at least \(\tfrac12\log(2q/m)\).

A full packing exists. For each unordered \(\{a,b\}\) with \(a\ne b\), match its off-diagonal input pair with the color-zero diagonal inputs at \((a,b^3)\) and \((b,a^3)\). The latter points have the same difference as the two elements \((a,a^3),(b,b^3)\) of \(B\). Cubing is a bijection because \(3\nmid 2^j-1\), so these reverse inputs partition the diagonal part. In this example \(|A|=2m(m-1)\) and \(|G|=m^2\). Covering an \(\eta\)-fraction of \(A\) gives \(2q/m\ge\eta(m-1)\), explicitly showing the necessary logarithmic entropy loss for this exchange rule. The density is of order \(1/|G|\), so the example leaves open a bound that uses density appreciably above a negative power of \(|G|\).

## Verification

The opposite-diagonal exclusion, equality for additive vertex scores across an exchange, and corner-freeness of the diagonal-union example under the Sidon condition are formalized against the official predicate. The Lean audit reports only standard axioms. The finite-field rank, packing and entropy arguments above are mathematical proofs. Lean source (`ColorTrades.lean`) · Axiom audit (`lean-audit.log`)

The instance in \(\mathbb F_8^2\) was checked exhaustively for corners and for the claimed full packing. It has 28 trades, eight outputs of multiplicity seven and 56 outputs of multiplicity one. Example audit (`example-audit.log`)
