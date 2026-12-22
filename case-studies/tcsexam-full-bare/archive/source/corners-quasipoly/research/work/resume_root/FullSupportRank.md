# Exponential estimate in rank for full arithmetic support

Let p be any prime, G=F_p^d, and X,Y,Z⊆G. If the full arithmetic support A={(x,y):x∈X,y∈Y,x+y∈Z} is corner-free, then |A|≤4|G|² exp(−d/50), uniformly in p.

Put W={(x−z,y−z):(x,y)∈A,z=x+y}. The map (x,y)↦(−y,−x) is injective. Every w∈W is represented uniquely by (x',y',z')∈X×Y×Z with w=(x'−z',y'−z'). Compared with its designated representative (x,y,x+y), any other representative shifts all three coordinates by the same h. The base and two arms with step h would all be in the full support, since their sums are z or z+h, so h=0.

Let T be the four-mode indicator of these two equalities, over F_p on X×Y×Z×W. If r_i is the number of slices whose single-mode factors are on the ith mode, then its weighted slice cost satisfies |W|≤|G|(r_X+r_Y+r_Z)+r_W. Assign injective integer weights to X,Y,Z with distinct triple sums (use disjoint base-place ranges), and for each w take minus the total weight of its unique representative. All support has zero total weight. Take annihilator subspaces for the one-mode factors and row-echelon pivot vectors ordered by increasing weight. A missing pivot label of X,Y,Z spoils at most |G| distinguished quadruples, since it belongs to at most |G| additive triples. A missing W label spoils one. A putative smaller weighted cost would leave one quadruple with all four labels pivots. Pivot vectors have support at weights no lower than their pivots. Zero total weight and injectivity leave only the distinguished term in their evaluation. It is nonzero, contradicting annihilation.

The tensor is the polynomial function product over j=1,...,d of
(1−(x'_j−z'_j−u_j)^(p−1))(1−(y'_j−z'_j−v_j)^(p−1)).
Its total degree is at most 2d(p−1), and reducing each variable to degrees in [0,p−1] preserves this. Every monomial has degree at most (2/5)d(p−1) in one of X,Y,Z, or at most (4/5)d(p−1) in W. Group by an assigned low mode and its monomial. For m variables, the number of monomials with degree at most (2/5)m(p−1) is at most p^m exp(−m/50) by the lower Hoeffding bound on the independent uniform normalized exponents in [0,1]. Thus r_i≤|G|exp(−d/50) in X,Y,Z and r_W≤|G|²exp(−d/25). The weighted lower bound yields the proposition.

For arbitrary A, W still exists but does not have unique representations in the vertex masks X×Y×Z. Restoring this with indicators of membership of the two shifted arms couples modes and invalidates the bounded-degree slice count. The proposition supplies a finished full-support theorem including characteristic two. A low-cost reduction of arbitrary corner-free sets to this case is open.

## Quantitative hull holes, all characteristics

The weighted cost argument applies to any family of additive triples whose projected labels W have unique representations in X×Y×Z. A reviewer independently observed a direct near-full version. For corner-free A⊂S, with S its arithmetic hull, every alternative representation at an A base produces at least one arm in S\A. A fixed hole can be the horizontal arm for at most |G| bases, all in its column, and the vertical arm for at most |G| bases, all in its row. Thus at least |A|−2|G||S\A| labels remain unique. Apply the rank bound to those labels alone.

For G=F_p^d, restrict to the product cosets of any k-dimensional subgroup H, translating both coordinates. The restricted hull comes from the cosets of the three original masks, so its hole count sums to |S\A|. The resulting estimate is
δ ≤ 4 exp(−k/50) + 2 p^k |S\A|/|G|²,
where δ=|A|/|G|². For k=ceil(50 log(8/δ))≤d this forces |S\A|/|G|²≥δ/(4p^k).

One can retain a weighted count by choosing H uniformly. For each H at least |A|/2 bases have a nonzero shift in H satisfying the three arithmetic mask restrictions. Each fixed nonzero shift occurs in H with probability (p^k−1)/(|G|−1). Hence the number of admissible base/shift pairs is at least |A|(|G|−1)/(2(p^k−1)). At a charged missing arm (u,v), the number of eligible horizontal bases is at most its A column degree and the number of vertical bases is at most its A row degree, because the base determines the shift in each case. Thus the same lower bound holds for the sum of row-plus-column degrees over all holes. This includes characteristic two, although its underlying fiber weight differs from the odd-characteristic diagonal progression count.

The hull may have many holes. These estimates control near-full localized cells and do not force an arbitrary corner-free set into one.

## Arbitrary A with low algebraic matrix rank

For arbitrary corner-free A, let R be the rank over F_p of its 0/1 adjacency matrix (x,y). Then
|A|≤4 R² |G|² exp(−d/50).
Use the same four-mode tensor, but multiply by 1_A(x',−u) and 1_A(−v,y'), where w=(u,v)=(−y,−x) is the chosen base label. The multiplied tensor has unique representatives because both arms must now really be in A. Decompose each multiplication factor by a rank-R factorization of the original matrix. Their product is a sum of R² products of functions on individual modes. Multiplying the unmultipled tensor by a product of individual factors preserves its weighted slice upper bound, and summing costs at most R² times that bound. The unique-support lower bound is unchanged. This gives a row-rank obstruction, but no small-rank approximation with exact arm support is available for an arbitrary A.
