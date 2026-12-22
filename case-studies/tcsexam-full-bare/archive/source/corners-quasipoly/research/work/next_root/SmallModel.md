# A small corner-free model from sparse vertex projections

Let \(G\) be cyclic or elementary abelian, and let \(A\) be a nonempty corner-free subset of \(G^2\). Let \(s_1\le s_2\le s_3\) be the sizes of its three used vertex sets, the first coordinates, the second coordinates, and the sums. For any integer \(1\le q\le |G|\), a corner-free \(A'\) in an abelian group of order between \(q/2\) and \(q\) can be chosen with
\[
 |A'|\ge \frac{|A|}{4}\prod_{i=1}^3(1+4s_i/q)^{-1}.
\]
In particular there is a model of size at most \(s_2\) and at least \(s_2/2\) with density at least \(|A|/(500s_2s_3)\). All constants are uniform in the cyclic order or field prime. The maps may change the group and the set and need not preserve unrelated additive relations.

## Triangle preservation under separate vertex injections

Identify \((x,y)\in A\) with \((x,y,z=x+y)\), and label the three vertex roles separately. Its three pair projections have precisely the triangles furnished by \(A\) if \(A\) is corner-free. Indeed any triangle consisting of \((x,y)\), \((x,z)\), \((y,z)\) witnesses a corner of step \(z-x-y\), unless that step is zero. Conversely, any corner of nonzero step gives such a triangle outside the additive surface.

Suppose a subset of the input triples is mapped by separate vertex functions \(\phi_i\), each injective on the used vertices of that role, and each mapped triple satisfies \(\phi_1(x)+\phi_2(y)=\phi_3(z)\). Any triangle in the image's three projections lifts, by rolewise injectivity, to a triangle in the input's three projections. Its three edges therefore come from the same original additive triple, which belongs to the selected subset since its first pair does. Thus the image is again corner-free and has the selected cardinality. The argument only uses one-way preservation of additive equations on the retained triples.

## A randomized model over prime fields, with arbitrary target scale

For \(G=\mathbb F_p^d\), take \(q<|G|\) and write \(q'=p^k r\), where \(k=\lfloor\log_p q\rfloor\) and \(r=\lfloor q/p^k\rfloor\). Then \(1\le r<p\), \(q/2\le q'\le q\), and the target is \(\mathbb F_p^k\times\mathbb Z/r\mathbb Z\). Choose a uniform linear map \(L:G\to\mathbb F_p^{k+1}\) and independent uniform biases \(a,b\in\mathbb F_p^{k+1}\) for the first and second roles. Use bias \(a+b\) in the third. In each role keep the first \(k\) outputs of the biased map, and send the last field value, represented in \(\{0,\ldots,p-1\}\), to its residue mod \(r\). Within one role, at two fixed distinct vertices the two biased field values are independent uniform vectors. Indeed the linear map of their nonzero difference is uniform, and the role bias is independently uniform. Thus the collision probability is at most \(p^{-k}\lceil p/r\rceil/p\le 2/q'\le4/q\). This claim only concerns two vertices in the same role and requires no independence across roles.

In each used role and each image label, choose one original representative uniformly, independently of the choices in the other roles. A fixed input triple survives if its three vertices are chosen. Conditional on the maps this probability equals \(1/(D_1D_2D_3)\), where \(D_i\ge1\) is the number of competitors including the vertex itself. Each \(\mathbf E D_i\le1+4s_i/q\). The function \((d_i)\mapsto\prod_i d_i^{-1}\) is convex since its log is convex. Jensen gives the asserted lower product for the probability of surviving. Taking expectations gives a deterministic choice retaining at least the corresponding fraction.

The first \(k\) coordinates are additive on every retained triple. On the last coordinate in integer representatives the equation is \(\widetilde L_1(x)+\widetilde L_2(y)=\widetilde L_3(z)+jp\) with \(j\in\{0,1\}\). Pick the larger carry class among the retained triples, and add \(jp\bmod r\) to the last coordinate of the third-role vertex map on this class. This repairs additivity and preserves all rolewise injectivities. There is a factor \(1/2\) in cardinality. For \(q=|G|\), use the original set.

## Cyclic case

Represent the cyclic group of order \(n\) by \([0,n-1]\), retain the larger of the two carry classes of its original triples, and lift to a prime field \(\mathbb F_p\) with \(p>2n\). The three maps are the integer representatives, with the fixed carry \(jn\) added to the third, reduced mod \(p\). They are injective on their own roles and respect the exact equation. No density estimate in that intermediate field is needed, and there is a prime above \(2n\) by Euclid's theorem. Apply the prime-field random model for desired \(q\le n\); for \(d=1\) it uses only a cyclic target \(\mathbb Z/q\mathbb Z\). The two carry selections together cost at most a factor 4.

## The bridge and its limit

For a product restriction of \(A\) cutting any two role sets to size at most \(q\), its third size is at most \(n\), so this construction gives a corner-free model of order in \([q/2,q]\) with density at least the retained original mass divided by \(500nq\). In particular a box containing a fraction much larger than \(q/n\) of the original points gives an ambient density increase without any common subgroup or arithmetic regularity hypothesis. For unbalanced boxes this lower bound uses the two largest absolute support sizes. A rectangle gain measured on the two smallest supports does not suffice. A complete route would need a corner-specific proof of concentration of the indicated magnitude or another estimate for the same parent potential. Compression of this sort does not need or supply exact subgroup-coset fibers.

## Entropy form over prime fields

For \(G=\mathbb F_p^d\), let \(P\) be any law on nonempty corner-free \(A\), with joint entropy \(H(P)\) and role entropies \(h_1\le h_2\le h_3\). There exist asymptotic models of Cartesian powers with ambient log-size per copy \(h_2+o(1)\) and log-density deficit per copy at most \(h_2+h_3-H(P)+o(1)\). The latter is the largest pair mutual information since each pair determines its triple.

For rational \(P\), take a type class of words of length \(m\) whose empirical law equals \(P\). It is a subset of \(A^m\), hence corner-free. Multinomial counts give log size \(mH(P)+O_P(\log m)\). The role supports are precisely their marginal type classes, by permutations of a fixed word of the common joint type, with log sizes \(mh_i+O_P(\log m)\). Applying the bound to this set proves the assertion along the allowable multiples of the type denominator. General \(P\) follows by rational approximation and a diagonal subsequence.

A cut can improve one pair's mutual information and worsen another pair's mutual information. The asymptotic model uses the maximum of the three. A gain in a chosen pair alone does not give the desired improvement.
