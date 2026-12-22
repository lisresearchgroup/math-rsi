# Transfer review

The STAR iteration works conditionally on a complete directed difference game with a shared diagonal color and an injective answer realization. The checks below give the quantitative graph reduction and the algebra behind the point and color operations. The remaining obligation is to obtain that base game while preserving the original hypotheses. A crossed two-copy gadget preserves the value gap and no-ℤ, and odd paths make it complete. Its diagonal colors can still differ. Even paths give a common diagonal color and can erase both hypotheses. An explicit example establishes the latter failure.

## Weighted path and quotient reduction

Work with an exact sequence $0\to A\to E\xrightarrow{\pi} Q_0\to0$ and question labels in $Q_0$ summing to zero on each supported edge. Each strategy assigns an $E^n$-lift of its label. The acceptance equation is that the three lifts sum to zero. The local-offset equivalence in the supplied reduction gives this form.

A useful path inequality holds for a finite edge law $D(u,v)$, including multiple edges with labels. Let $B(u,v)$ be its sublaw of successful edges for fixed strategies, obtained by summing over the extra labels. Use the **unconditioned** marginals of $D$ in the random walk. In particular the killed transition from $u$ to $v$ is $B(u,v)/D_U(u)$. Set $T:L^2(D_U)\to L^2(D_V)$ to the corresponding killed conditional operator and write $P=\langle 1,T1\rangle$. Starting in stationarity on the $U$ side, the probability that all $2k$ edges of a walk succeed is
$$
 \langle 1,(T^*T)^k1\rangle\ \geq\ \langle 1,T^*T1\rangle^k\ \geq\ P^{2k}.
$$
The two inequalities are Jensen for the spectral measure of the positive operator and Cauchy–Schwarz on the $V$ marginal. For an odd walk of length $2k+1$ the same assertion with lower bound $P^{2k+1}$ follows from the tree calculation below. In a zero-sum game, alternating successful walk equations telescope.

More generally, fix a tree of $m$ edge samples. Generate the root from a law $D$ and each child from $D$ conditional on a specified projection of its parent edge. If a winning event has mass $P>0$ under $D$, repeat the tree sampling with $D$ conditioned on that event, denoted $D_+$. Every node has marginal $D_+$ in the latter sampling. The chain rule for relative entropy gives divergence at most $m\log(1/P)$ between the two tree laws: at each child the averaged conditional divergence is the full divergence minus the divergence of the shared projection. The conditioned tree is supported on the event that all edges win, so the probability of that event under the original tree law is at least $P^m$. The template and its projections are fixed when passing from a one-coordinate law to its product. This argument supplies the odd-walk and STAR bounds.

There is also an elementary finite-sum proof with a harmless constant. If the tree uses \(r\) different projection maps and the winning set has mass \(P>0\), set \(\delta=P/(2r)\). Among subsets \(S\) of the winning set, maximize
\[
 \Pr(S)-\delta\sum_i\Pr\bigl(\pi_i^{-1}(\pi_i(S))\bigr).
\]
The maximizing set has mass at least \(P/2\). Every projection fiber meeting it has conditional \(S\)-mass at least \(\delta\): otherwise deleting that fiber loses less mass than the saving in its projection penalty, and all other penalties decrease weakly. Thus starting and remaining in \(S\) has probability at least \((P/2)\delta^{m-1}\). This applies to the path and STAR gadgets and only changes their lower bounds by fixed constants. A fixed factor in the final upper decay bound can be removed by block concatenation as in the uniform proof.


For grouped saturation, let $U,V$ be the two parts of a bipartition of the players, with product law on repeated questions. The answer of a part is the sum of its member answers. Let $C$ be a component of the support graph and let
$$
 D_\infty(u,v)=\Pr(C)D_U(u\mid C)D_V(v\mid C)
$$
on the vertices of $C$, and zero across components. Odd walks of length $2k+1$ have endpoint laws $D_k$ supported on these component rectangles. Within each component the two-step chain is reversible, irreducible and has positive self-loops. Consequently $R_k=\max_{D_\infty(u,v)>0}D_k(u,v)/D_\infty(u,v)\to1$. The same strategies, with the same grouped endpoint lifts, succeed under $D_\infty^{\otimes n}$ with probability at least
$$
 R_k^{-n}P^{2k+1}. \tag{1}
$$
Here the graph, walk length and $R_k$ are one-coordinate data. Telescoping holds for the full repeated strategies because each internal grouped question agrees as an entire sequence. Spectral mixing is applied to the unconditioned graph.

If $V$ is a single player, its quotient label in $Q_0$ is constant on each component. Replace its question by $C$. Conditional on the component vector in $D_\infty^{\otimes n}$, its old question is independent of the other players' questions, so a maximizing lift on each component vector does at least as well as the old randomized lift. This proves the same lower comparison for the quotient game, with distribution the pushforward of $D$ to $(u,C)$. This pushforward is the same for $D$ and $D_\infty$. Any perfect strategy for the quotient pulls back to a perfect old strategy. Any integer embedding of the quotient pulls back to an embedding, so no-ℤ descends by surjectivity on questions. The projection for the single player can be iterated with different choices of that player. There is a shorter proof of exponential transfer that avoids spectral convergence. Choose one sufficiently long odd length so that every pair of opposite vertices in each component is reachable at that length. Backtracking pads all shorter paths. Then the path law $D_k$ contains a positive mixture component $\beta D_\infty$, by finiteness and full support on the component rectangles. In a repetition, condition on the flags for that component and freeze the other questions. If the quotient has bound $2^{-cn}$, the saturated law has the same bound by independent best response, and $D_k$ has bound $(1-\beta+\beta 2^{-c})^n$. Combining with the path lower bound $P^{2k+1}$ transfers exponential decay. This proof needs only a support argument about paths, a mixture argument, and a quantitative lower bound for successful walks.

The same transfer can use deterministic representatives. Push the solved quotient law back along one chosen representative for each active single-player class, with the corresponding local target offset. Decay transfers to that representative law by local maps. Its support lies inside the support of a sufficiently enlarged path law. The support-mixture comparison then transfers decay to the enlarged law, and the walk inequality transfers it to the original one. This also works when the chosen quotient class is contained in a connected component and does not exhaust it. For simultaneous closure in all three roles, apply the three grouped path laws in sequence and iterate. Each step contains the previous support and transfers decay backwards, and the increasing sequence of finite supports has a stationary stage. This gives the three interchange properties with the same additive realization and without any spectral convergence input.


## STAR algebra and comparisons

Suppose the first two question sets are a common set $W$, the supported edges are $(a,b,L(a,b))$ for **every** $a,b\in W$, and $L(a,a)=I$ for all $a$. The first two point labels are $q(a)$ and $-q(b)$. A color $c$ has displacement $\delta(c)$, with $q(a)-q(b)=\delta(L(a,b))$, and the third question label is $-\delta(c)$. Assume the finite extension into which answers inject has already been constructed.

The STAR center $(u,v,L(u,v))$ has negative sign. Its three positive leaves respectively share $X,Y,Z$ with it. Taking the boundary roles in the order in the request, the new grouped graph has vertices
$$
 ((a,b),(c,d))\quad\text{and}\quad (L(u,d),L(a,v)),
 \qquad L(u,v)=L(b,c). \tag{2}
$$
Every boundary ordered pair occurs: take $u=b,v=c$. The tree bound gives success at least $P^4$ for the strategies that sum the two leaf answers in each boundary role. This is a fixed tree of four original edges, sampled in stationarity by conditioning each leaf on its specified center question. No coordinatewise swapping of a repeated strategy is used. The displacement of the color product is the sum of its two displacements. Equation (2) makes it equal to $q(a)+q(b)-q(c)-q(d)$.

Group the first two roles and quotient the third by its graph components to define $L'$. The identity color is the component of $(I,I)$. For $((a,b),(a,b))$ choose $u=b,v=a$ to see that this color is again common to all diagonals. If $L(d,a)=L(b,c)$, taking $u=d,v=a$ links $((a,b),(c,d))$ to $(I,I)$. This is a sufficient condition. It need not describe the whole identity component after saturation.

**Swapping requires a further merger.** From $L'(A,B)=I'$ and the diagonal edges $(A,A,I')$, $(B,B,I')$, the two point symbols $A,B$ can be merged in each role by single-player saturation. Quotient both point roles by these links and regroup the third. If needed, repeat until every identity link identifies its two point symbols. Each nontrivial step reduces the total number of point or color symbols. In particular the swap $(a,b)\sim(b,a)$ is an actual equality of merged point questions. Mere equality of the color to $I'$ on their connecting edge does not make $L'$ invariant against arbitrary second questions.

After stabilization and regrouping, define the table from the unique color of each ordered pair. Every ordered pair still occurs by the witness in (2), and every quotient color occurs. In fact, arbitrary raw colors \(r=L(a,a')\) and \(s=L(b,b')\) appear together at the boundary pair \(((b,a),(b',a'))\) with center \((a,b')\). The point quotient is common to both sides. Choose one \(E\)-representative of its projected label on the first side and its negative on the second side. Every collapsed color class also has constant projected displacement, and the identity class can take lift zero. On each supported triple the three chosen lifts sum in the image of the same injective answer map. Its inverse on the image defines the new target and gives exactly the required local offsets on old representatives. Finiteness and injectivity of the original extension are preserved.


With point mergers, the proposed medial calculation is valid. In
$$
 L'((b,d),(a,b))=L'((c,d),(a,c)),
$$
swap each first pair and use (2) with $(u,v)=(b,a)$ and $(c,a)$, respectively. Both sides use product color $(I,L(d,a))$. At the following level the identity link therefore identifies $((a,b),(c,d))$ with $((a,c),(b,d))$. Without the point merger, the displayed color equality need not hold. For the complete coloring on three symbols that assigns a distinct color to every ordered off-diagonal pair, it fails for $a=b=0,c=1,d=2$ in the raw grouped STAR graph.

**Padded maps preserve imperfection.** For every fixed $b$ and every old edge $(a,c,L(a,c))$, the STAR contains
$$
 ((a,b),(c,b),(I,L(a,c))).
$$
Use $(u,v)=(b,c)$ in (2). Pull back any perfect STAR lifts along this padded edge, subtract a fixed lift of $q(b)$ from the first answer, and add it to the second. The third product color has the old displacement. This gives a perfect old strategy. The padding continues to work after quotienting the roles. To check no-ℤ, restrict an integer embedding to these edges for each $b$, and also to edges $((b,a),(b,c),(L(a,c),I))$, which are obtained from $(u,v)=(a,b)$. The first restrictions show that each point function is constant in its first entry for fixed second entry, and the second restrictions give constancy in the second entry. Every product color occurs, giving constancy of the third function. Quotients preserve no-ℤ as above. Injectivity of the answer map is retained by keeping the same extension and using the indicated sums of quotient labels and fixed local offsets.

The padding also transports colors: at the next level, $L'((a,b),(c,b))$ is the image of the product color $(I,L(a,c))$ regardless of $b$. If $L(x,y)=L(x',y')$, (2) gives $(y',x)\sim(y,x')$, and the point swaps allow any order. Thus original equal-color differences generate the intended relations on multisets of leaves. Swaps and medial suffice for all permutations of a balanced binary tree's leaves: use induction within the two halves, and conjugate a within-half transposition by medial to get a transposition across the halves. Medial at the root exchanges two middle subtrees, one from each half.

## Direct-limit and finite-stage checks

With a basepoint $o$ and common padding by $o$ on points and by $I$ on colors, the operations must commute with padding. On points this is the medial equality with two inputs $o$, and on colors it follows by realizing all colors by pairs and applying the point equality in both arguments. In the colimit the unit, commutativity and medial imply associativity. Realizing a product color by simultaneous addition of its endpoint representatives gives
$$
 L(x,y)+L(z,w)=L(x+z,y+w).
$$
It follows that $L(x,y)+L(y,x)=I$ and that $L(x,y)=q(x)-q(y)$ for $q(x)=L(x,o)$. To see the latter, add $L(y,o)$ and use $L(x+y,y)=L(x,o)$, which follows by translating both endpoints. This avoids needing cancellation for the point monoid.

The color group is generated by $q(x)$ from the initial finite point alphabet. Every new point is a sum of initial points and every color has endpoint representatives. If there were a nonzero homomorphism from this group to $\mathbb Z$, composing with $q,-q,-\mathrm{id}$ on the respective initial labels would be a nontrivial integer embedding. Because $q(o)=0$, constancy on the initial point alphabet forces the homomorphism to vanish on its generators. The finitely generated color group $Q$ is therefore finite. The initial displacement map to $Q_0$ respects the relations and the padding, and descends to $Q$.

Every $q\in Q$ is a difference of point presentations. Choose $q=q(a_q)-q(b_q)$ simultaneously for all $q$, and put $B=\sum_q b_q$ in the point monoid. The points $a_q+\sum_{r\ne q}b_r$ have labels $q+q(B)$. Their difference colors are the common $q-r$ colors. All presentations and equalities for finitely many $q,r\in Q$ hold at one finite stage of the direct limit. With local offsets removing $q(B)$, these supported edges give the full sum-zero game on $Q$.

For the pullback extension $E\times_{Q_0}Q\to Q$, a splitting induces a lift homomorphism $Q\to E$ of the displacement map. It would yield a perfect strategy for the initial complete base, by its expressions in terms of $q$ and differences. Thus it is nonsplit whenever that game has a strict gap. The same argument uses the initial game, rather than relying on strict gap of a newly selected restricted subgame. The supported full sum-zero law can be inserted as a positive mixture component of the finite-stage distribution. Conditioning on the flags of that component in the product distribution and freezing the other coordinates bounds the value by $(1-\beta+\beta 2^{-c})^n$ when the uniform subgame has bound $2^{-ck}$. These comparisons implement the required direction.

## The missing common-identity base

From the original game, take two independent edges $(x,y,z)$ and $(x',y',z')$. On the shared point alphabet $W=X\times Y$, ask
$$
 ((x,y'),(x',y),(z,z')).
$$
The first two strategies can be $F_W(w)=F_X(x)-F_Y(y)$ and its negative, and the third can be $H(z)-H(z')$. Their lifts have quotient labels $q_W(x,y)=q_X(x)-q_Y(y)$ and $q_Z(z)-q_Z(z')$, respectively. Both original wins imply the new win, giving $P^2$. Fixing one original edge yields a padded copy of the original game, and perfect new lifts would solve it after removing the fixed offsets. Restricting integer embeddings first with one edge fixed, then with the other edge fixed, shows that both point functions are constant separately in each of their entries and that the color function is too. Thus no-ℤ and strict gap both hold in this crossed game.

No-ℤ implies that the original $X,Y$ bipartite marginal graph is connected: component indices with opposite signs on the two sides, and a zero third map, otherwise give a nontrivial integer embedding. All questions occur. The crossed $W,W$ bipartite graph is also connected. A walk is the synchronized walk on two copies of the original $X,Y$ graph with opposite orientations. Pad the shorter original walk by backtracks to match parity and length. In particular choose one odd length for walks between every opposed pair of $W$ vertices. Give the third player the whole alternating color word. The odd walk bound produces a complete law after quotienting the third player. Repeating an original crossed edge back and forth gives the padded original edge with constant color word, so this operation retains strictness and no-ℤ.

The common diagonal color does **not** follow. Each color on an odd path fixes **both**
$$
 q_X(x)+q_Y(y')\quad\text{and}\quad q_X(x')+q_Y(y)
$$
for its endpoints $(x,y),(x',y')$. These are the alternating sums of the original $Z$ labels on the two paths. On a diagonal they both equal $q_X(x)+q_Y(y)$, which need not be constant. Passing to grouped components cannot remove either invariant. The same two invariants persist under raw STAR: on a boundary pair $((a,b),(c,d))$ they become $A(a)+A(b)+B(c)+B(d)$ and $B(a)+B(b)+A(c)+A(d)$ for $A(x,y)=q_X(x)$, $B(x,y)=q_Y(y)$. They are obtained by summing the respective invariants of the two product colors in (2). Merging single-player questions using actual shared support preserves these invariants as well. A different support gadget, or a STAR proof handling these extra labels, is required.

An **even** walk in the same crossed bipartite graph, between two left endpoints, instead gives a common identity. For every original color $v=(z,z')$, any $W$-point incident to $v$ can backtrack to itself using the all-$v$ word. The $W,v$ marginal is the product of the $X,Z$ and $Y,Z$ marginal graphs; it has connected projections by no-ℤ and by synchronized backtracks. Thus all diagonal pairs are in one grouped component. The even walk does not inherit the gap or no-ℤ. Its word relations can split into separate constraints on an $X\to X$ path and a $Y\to Y$ path. The example below makes these constraints too weak, at every even length.

## A finite stress test for walk-based base reductions

Take $X=Y=\{0,1,2,3,4\}$, $Z=\{0,\ldots,7\}$, and uniform weight on the following sixteen edges, listed as the two $XY$ edges for each $z$.

| z | XY edges |
|---|---|
| 0 | (2,2), (4,3) |
| 1 | (1,1), (3,4) |
| 2 | (0,2), (3,1) |
| 3 | (1,3), (2,1) |
| 4 | (1,2), (4,0) |
| 5 | (0,1), (1,0) |
| 6 | (0,0), (2,3) |
| 7 | (2,4), (3,2) |

Put $b_X=b_Y=(0,0,1,1,1)$, $b_Z=(0,0,1,1,1,0,0,0)$, and take the $\mathbb Z/2$ target $(b_X+b_Y+b_Z)/2$ on the edges. The bits realize the target injectively in $\mathbb Z/4$. Eliminate each $Z$ variable by subtracting its second equation from its first, and set the two base values $x_0,y_0$ to zero. The resulting $8\times8$ coefficient matrix has determinant $-6$. Its rows in the order of the table are
```
 0  1  0 -1   0  1 -1  0
 1  0 -1  0   1  0  0 -1
 0  0 -1  0  -1  1  0  0
 1 -1  0  0  -1  0  1  0
 1  0  0 -1   0  1  0  0
-1  0  0  0   1  0  0  0
 0 -1  0  0   0  0 -1  0
 0  1 -1  0   0 -1  0  1
```
This gives no-ℤ. The target difference vector mod 2 is $(0,1,0,0,0,0,1,0)$. Rows with indices $3,5,6$ in zero-based numbering sum to zero mod 2, with right side 1, giving strict gap. The normalized universal quotient has order 6, so the obstruction is present in the canonical quotient and not only in a chosen realization.

For walks from $X$ back to $X$ through $Y$ with a prescribed sequence of $Z$ labels, consider two synchronized walks with the same word. Their first and second $X$ endpoints determine a graph on pairs of states. A two-step move is given by two edges sharing $Y$, with the ordered pair of $Z$ labels attached. The table is linear, so equal labels only give self-loops. Each ordered pair of distinct $Z$ labels occurs at most once at a common $Y$, so a nontrivial move with those labels has a unique ordered pair of $X$ endpoints. Indeed the unordered pairs of $Z$ labels occurring at a fixed $Y$ are disjoint as $Y$ varies. The analogous statements hold with $X,Y$ reversed. Hence two synchronized $X$ walks starting at different states cannot move apart from self-loops unless they first coincide, which such self-loops cannot achieve. A common word for two distinct ordered off-diagonal endpoint pairs is impossible; for paths with an off-diagonal endpoint pair the word fixes those endpoints. The same holds on the $Y$ side.

In the even crossed walk, the $X\to X$ and $Y\to Y$ words are independent columns. Their color components can therefore identify only diagonal pairs with other diagonal pairs on each column, or identical off-diagonal pairs. For arbitrary single-coordinate lifts $F_X(x),F_Y(y)$, the separable lift $F_W(x,y)=F_X(x)-F_Y(y)$ has a difference constant on every grouped component, and the third player can answer its negative. This makes the even crossed base perfect. The same construction with arbitrary integer functions gives nontrivial integer embeddings.

This obstruction also survives the prescribed cyclic label lift for this example. Use \(B=\mathbb Z/4\) and replace each lifted label \(a\) by \(a-b_X(x)\), and similarly for the other roles. The new labels sum to zero over \(B\), uniformly and independently of the original edge, since the bits realize \(2t\). Hence a lifted crossed path is the product of the same original path and a path in the uniform \(B\)-label game. The \(B\)-difference between the endpoints of each even column is determined by its \(B\)-word. Adding the raw \(B\) labels to the bit lifts gives lifts whose endpoint differences still factor over the grouped components. The lifted even base is again perfect, and embeddings ignoring the labels still show failure of no-ℤ. For the universal extension, retain the \(B\)-label contributions in its separate \(B\) summand and take arbitrary lifts of the original point labels in the original universal extension. The same factoring argument applies. Indeed, in this example the base target is zero, so the normalized universal extension of the lift is \(B\oplus U_{\rm orig}\), with answer map \(a\mapsto(i(a),j(a))\). For each supported original edge, its complete label triples give the Pexider equation in the universal extension. Fiber increments therefore define a common \(B\)-homomorphism on the three incident vertices. Original support connectivity makes this homomorphism the same at every vertex. Subtracting its composition with \(i\) from the lifted answer map gives the original universal relations on the zero-label point generators. These maps are inverse to sending each lifted point generator to its raw label in \(B\) and its original point generator in \(U_{\rm orig}\).



## Other endpoints of the original path probe

Relaxing each side of the grouped two-player derivative test to an arbitrary answer function makes that game perfect when the original answers inject into the realization. The quotient displacement of the endpoint pair agrees with that determined by the word (up to the sign assigned to the word player). For each displacement choose one common lift to \(E\); let the two sides use that lift and its negative. These are legal lifts and always sum to zero. The constraint \(D_F(x,x')=F(x)-F(x')\) is therefore essential. A matrix-norm proof for an unrestricted two-player game would lose precisely this constraint.


A useful sufficient transfer condition for a path from $X$ back to $X$ is the following. Group the $X$-endpoint pair against the path's remaining-player word. Assume there is $H\le Q_0$ with nonsplit restricted extension, and point selections $x_+(q),x_-(q)$ for two affine cosets of $H$, such that for each $d\in H$ all endpoint pairs
$$
 u(q,d)=(x_+(q),x_-(q-d))
$$
belong to one grouped component. Let $K$ be the reversible two-step chain on endpoint pairs, through word vertices. For a walk of length $2\ell$ in the original graph and $k$ steps of $K$, Cauchy–Schwarz gives a collision of two endpoint differences with probability at least $P^{4\ell k}$. Mixing compares this to independent endpoint pairs within the same component, at factor $R_k^n$ tending to a per-coordinate factor of 1. The ideal law includes as a fixed mixture component the pairs $u(q,d),u(0,d)$ for uniform $q,d\in H$. On those coordinates, freeze all other endpoint questions. A collision is exactly a sum-zero lift test on $(q,-(q-d),-d)$: the second endpoint difference at $u(0,d)$ is a lift of the requisite third label after subtracting the coset offsets. The uniform bound and the mixture argument now give exponential decay. The stress test above prevents the needed components on the $X$ and $Y$ sides for the specified even words.

A corollary of the incidence presentation is that ordinary convolution actually does fill the correct uniform support. For normalized universal quotient $Q_0$, put $Q_X,Q_Y,Q_Z$ for the subgroups generated by the corresponding point labels. The supported triples generate $ker(Q_X\oplus Q_Y\oplus Q_Z\to Q_0)$: lift any element of the kernel to the free difference-coordinate group and express it in the edge relations. Each bipartite projection of the generated subgroup is full. For example, a walk through adjacent $Y$ vertices expresses $(q_X(x),0)$ as a sum of projected edge differences; do the same on the other side. Full pair projections imply $Q_X=Q_Y=Q_Z=Q_0$. The base edge is zero, so the law of sums of independent edge samples converges to uniform sum-zero by finite aperiodic random-walk mixing. Convolution retains the correlated decompositions of the sums in each player's lift strategy. Independent reconstruction of these decompositions can incur an exponential loss even in a uniform example. With $k$ summands over a uniform group, conditional on the three aggregate questions, independent reconstruction satisfies each summand's sum-zero constraint with probability $|Q_0|^{-(k-1)}$ per coordinate. Thus the aggregate mixing estimate alone gives no strategy transfer.
