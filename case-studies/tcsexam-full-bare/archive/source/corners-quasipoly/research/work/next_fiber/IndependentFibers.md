# Rigidity of independent sum-fiber transformations

Write a set by its sum fibers \(X_s=\{x:(x,s-x)\in A\}\). Suppose \(n=|G|\ge5\). Let \(F_s:\mathcal P(G)\to\mathcal P(G)\) be arbitrary maps with \(|F_s(X)|\ge|X|\), and suppose replacing each \(X_s\) by \(F_s(X_s)\) preserves corner-freeness for every corner-free input. Then for some fixed \(c\in G\), the maps have one of the forms
\[
 F_s(X)=X+c \quad\text{for all }s,X,\qquad
 F_s(X)=s-X+c \quad\text{for all }s,X.
\]
These are a point translation preserving the sum and its composite with swapping coordinates. There are no other universal nondecreasing operations that act separately on the sum fibers. The result allows arbitrary movements of individual points and color-dependent rules. It leaves open transformations that use other fibers as inputs, accept a loss on some fibers, or have hypotheses excluding the sparse probe inputs below.

## 1. Recover all singleton maps

For \(h\in G\), put \(D_h(X)=\{x:x,x+h\in X\}\). A corner of step \(h=s-t\ne0\) with base sum color \(t\) and arm sum color \(s\) exists exactly when \(X_t\cap D_h(X_s)\ne\varnothing\). If the only occupied colors are \(s,t\) and \(X_t\) is a singleton, this is the only possible direction because two nonzero-step arms cannot share the singleton color.

A single full fiber stays full and forces all other output fibers empty. Thus \(F_t(\varnothing)=\varnothing\) for every \(t\). For a singleton \(\{a\}\) at \(t\), put \(G\setminus\{a\}\) at \(s=t+h\) for any \(h\ne0\). The input is legal. The output at \(s\) cannot be full and therefore has exactly one hole \(b_s(a)\). The singleton output is a subset of \(\{b_s(a),b_s(a)-h\}\). It cannot have two points, since its fixed unordered nonzero differences would have to be \(\{h,-h\}\) for every \(h\ne0\). Write the singleton output as \(\{\phi_t(a)\}\).

Using either safe singleton input \(\{a\}\) or \(\{a-h\}\) with the same nearly full fiber gives
\[
 \phi_t(a),\phi_t(a-h)\in\{b_s(a),b_s(a)-h\},\qquad h=s-t\ne0. \tag{1}
\]
In particular \(\phi_t(x)-\phi_t(y)\in\{0,x-y,y-x\}\). A map \(\phi\) with this pair property is either constant or \(x\mapsto\varepsilon x+c\) with \(\varepsilon=\pm1\). To see this, subtract its value at zero. Each \(x\) maps to \(0\) or \(\pm x\). If some nonzero \(a\) maps to zero and some \(y\) has nonzero image, applying the pair property gives \(a=2y\). Thus \(a\) is the only nonzero input with zero image, and all \(n-2\) other nonzero points lie in a single coset of \(G[2]=\ker(2)\). The coset has size at most \(n/2\) since \(2y=a\ne0\), a contradiction. If all nonzero inputs have nonzero image, two opposite sign choices at non-2-torsion points \(x,y\) force \(y=-x\); any third non-2-torsion point then gives a contradiction by comparing it with the opposite choice. If the doubling map is nontrivial there are at least \(n/2\) non-2-torsion points and hence at least three. If doubling is trivial, the two signs coincide. This proves the classification.

There cannot be a constant \(\phi_t\) and a sign permutation \(\phi_u\) in different colors. With \(s\) distinct from \(t,u\), (1) traps \(b_s(a)\) in a fixed two-element set from \(\phi_t\), and then \(\phi_u(a)\) in a fixed set of at most four elements. This contradicts \(n\ge5\).

## 2. Exclude all constant singleton maps

Suppose each \(\phi_t\) is a constant \(p_t\). Fix \(a\) and abbreviate \(b_s=b_s(a)\). For every \(t\ne s\), equation (1) now states \(p_t=b_s\) or \(p_t-t=b_s-s\). If at least three distinct colors satisfy \(p_t=c\), the condition for any \(s\) sees at least two of these colors other than \(s\). Their values \(p_t-t\) are distinct, forcing \(b_s=c\). Then \(p_t\ne c\) would require \(p_t-t=c-s\) for all \(s\ne t\), impossible. Thus all \(p_t=c\). Similarly, if at least three distinct colors satisfy \(p_t-t=c\), then \(b_s-s=c\) for every \(s\), and consequently \(p_t-t=c\) for every \(t\). For \(n\ge6\), applying the dichotomy at a single fixed \(s\) gives one of these cases by pigeonhole.

For \(n=5\), either one class contains three colors at some \(s\), with the same consequence, or every \(s\) has exactly two colors \(t\ne s\) with \(p_t=b_s\) and two with \(p_t-t=b_s-s\), with no overlap. In the latter case, the two hypotheses imply \(p_s\ne b_s\) and \(p_s-s\ne b_s-s\); otherwise the appropriate class would have three colors globally and give the previous conclusion. Thus \(b_s\) is a value of multiplicity exactly two among the five \(p_t\), and \(b_s-s\) a value of multiplicity exactly two among the five \(p_t-t\). Each of the two lists has at most two such values. Yet the pairs \((b_s,b_s-s)\) for all five \(s\) are distinct, since the pair determines \(s\). This contradicts the product bound of four.

In either case, compose the output with a common translation, and if needed swap point coordinates, to normalize \(p_t=0\) for every \(t\). For every proper input fiber \(X\subsetneq G\) and every \(h\ne0\), a safe singleton can be placed at color \(s-h\) because \(D_h(X)\ne G\). As this singleton maps to zero, \(0\notin D_h(F_s(X))\) for every nonzero \(h\). Consequently the output of every proper \(X\) with \(|X|\ge2\) omits zero: if it contained zero and another point \(h\), its \(h\)-derivative would contain zero.

Fix a color \(t\) and a two-element input \(P\), with output \(Y=F_t(P)\). For each \(h\ne0\), place \(G\setminus P\) at \(s=t+h\). These two disjoint input fibers are legal. The output at \(s\) has a missing-point set \(M_s\) containing zero and of size at most two. To avoid a corner, \(Y\subseteq M_s\cup(M_s-h)\). Since \(0\notin Y\), this gives \(|Y|\le3\). Choose a nonzero \(h\) outside \(-Y\), possible as \(n\ge5\). Then the inclusion forces \(Y=\{b,b-h\}\), where \(b\) is the second point of \(M_s\). In particular \(|Y|=2\). Writing \(Y=\{y,z\}\), we conclude every nonzero \(h\) lies in \(\{-y,-z,y-z,z-y\}\). This contradicts \(n\ge6\).

The remaining order-five group is cyclic. In \(\mathbb Z/5\), the requirement that \(\{-y,-z,y-z,z-y\}\) has four elements, with \(y,z\ne0\), leaves \(Y=\{\pm1\}\) or \(\{\pm2\}\) (check the six unordered pairs in \(\{1,2,3,4\}\)). For each color \(t\), let \(\mathcal S_t\) be the family of two-element inputs yielding \(\{\pm1\}\), and write \(a_t=|\mathcal S_t|\). Disjoint input pairs are always legal. For colors differing by \(\pm2\), two output fibers both equal to \(\{\pm1\}\) are illegal, so every pair in \(\mathcal S_t\) intersects every pair in \(\mathcal S_s\). For colors differing by \(\pm1\), the same applies to the complementary families, since two copies of \(\{\pm2\}\) are illegal. The bipartite disjointness graph on two copies of all two-element subsets of a five-element set is 3-regular and connected. Regularity gives \(a_s+a_t\le10\) for the first color difference and \(a_s+a_t\ge10\) for the second. To check connectedness, the graph on one copy is connected (pairs meeting in one point have a common disjoint pair) and has the five-cycle \(01,23,04,12,34,01\). Hence paths of both parities exist between every two vertices, proving connectedness of the doubled graph. Equality in the cross-intersection cardinal bound for two nonempty proper families would disconnect the doubled graph, since all the neighbors of the first family must lie in the complement of the second and saturation of the edge count gives the reverse neighborhood containment. Summing the upper and lower inequalities over the respective five color edges gives equality in both sums, and each edge of the first five-cycle then has \(a_s+a_t=10\). It follows \(a_t=5\) for every \(t\), contradicting connectedness. This excludes all-constant singleton maps also at order five.

## 3. Derivatives recover the entire rule

Now the \(\phi_t\) are all bijective. Using all safe singletons at \(s-h\) proves
\[
 D_h(F_s(X))\subseteq\phi_{s-h}(D_h(X)),\qquad h\ne0. \tag{2}
\]
Since \(\sum_{h\ne0}|D_h(Y)|=|Y|(|Y|-1)\), cardinality monotonicity and (2) give \(|F_s(X)|=|X|\) and every inclusion is an equality.

In the nonbinary case write \(\phi_t(a)=\varepsilon_t a+c_t\), and let \(H=G[2]\). For \(s-t\notin H\), the unordered pair in (1) singles out the missing point
\[
 b_s(a)=
 \begin{cases}
 a+c_t &\varepsilon_t=1,\\
 -a+s-t+c_t &\varepsilon_t=-1.
 \end{cases}
\]
If \(|G/H|\ge3\), choose \(s\) outside the H-cosets of any two colors \(t_1,t_2\). Equality of their formulas for every \(a\) forces a common sign and the same constant \(c_t-\mathbf 1_{\varepsilon_t=-1}t\). If \(|G/H|=2\), the same argument yields common parameters within each coset of \(H\). Here \(|H|\ge4\). For \(s,t\) in the same coset and \(h=s-t\ne0\), equation (1) gives \(\phi_t(a)-b_s(a)\in\{0,h\}\) for every \(a\). If the two coset signs differed, varying \(a\) changes this expression by the nonzero element of \(2G\), which is a group of order two. Choose \(h\ne0\) in \(H\) distinct from that element to rule out opposite signs. For common signs, all choices \(h\ne0\) in \(H\) force the difference of coset constants to lie in the intersection of all \(\{0,h\}\), hence to be zero. This gives the claimed two global symmetry parameters.

In the binary case write \(\phi_t(x)=x+c_t\), so
\[
 D_h(F_s(X))=D_h(X)+c_{s+h}. \tag{3}
\]
Take independent \(h,k\) and \(X=\{0,h,k\}\). Equation (3) forces the three pairwise nonzero differences of \(F_s(X)\) to be exactly \(h,k,h+k\). This three-point set is a translate \(X+b\), since every three-point subset of a coset of \(\langle h,k\rangle\) results from removing one point and all such subsets are translates. Comparing the derivatives at \(h,k\) gives \(c_{s+h}+b\in\langle h\rangle\) and \(c_{s+k}+b\in\langle k\rangle\), hence \(c_{s+h}+c_{s+k}\in\langle h,k\rangle\). For distinct \(u,v\), vary \(s\) outside their pair with \(h=s+u\) and \(k=s+v\). The planes are exactly those containing \(u+v\), whose intersection is \(\langle u+v\rangle\) because the rank is at least three. Therefore \(c_u+c_v\in\{0,u+v\}\). Subtracting \(c_0\) as in the singleton classification gives \(c_t=c_0\) for all \(t\), or \(c_t=c_0+t\) for all \(t\).

In all cases \(F_s(X)\) has exactly the nonzero derivatives of the proposed translated or reflected image \(X+c\) or \(s-X+c\), by equality in (2). In the reflected case use \(D_{-h}(X)=D_h(X)+h\). For sets of size at least two, taking the union over all nonzero derivatives recovers the set itself. Empty fibers and singletons were already determined, which completes the proof.

# Loss when a single rule prescribes affine-coset output

Suppose \(F_s=F\) for all colors and every input is sent to an affine coset or the empty set. Impose no size monotonicity. If \(h\notin X-X\) then the two-color input with identical fibers \(X\) in colors \(s,s+h\) is legal. As the outputs are also identical, this forces \(h\notin F(X)-F(X)\). Thus
\[
 F(X)-F(X)\subseteq X-X\quad\text{for every nonempty output.}
\]
In \(\mathbb F_2^d\), take \(X\) to be the Hamming ball of radius \(r=\lfloor d/2-\sqrt d\rfloor\), for sufficiently large \(d\). The density of \(X\) is bounded below by an absolute positive constant. Indeed the largest binomial mass is at the center, at least \((3/4)/(2\sqrt d+1)\) by the variance \(d/4\) and Chebyshev. A point between \(\sqrt d+O(1)\) and \(2\sqrt d+O(1)\) below the center has probability at least a constant times the central probability, by multiplying the successive binomial probability ratios \(1-O(j/d)\) up to \(j=2\sqrt d+O(1)\). Summing these \(\Omega(\sqrt d)\) points gives the lower bound.

All elements of \(X-X\) have weight at most \(2r\), whereas any \(k\)-dimensional binary subspace has a vector of weight at least \(k\) (project bijectively to a set of \(k\) independent coordinate positions, and lift their all-one vector). Thus even a nonempty output has \(|F(X)|\le2^{2r}\), and the retained fraction relative to \(|X|\) is \(O(2^{-2\sqrt d})\). No guarantee depending only on the relative density of the individual input fiber can hold for such a common affine-coset rule. This argument permits relocating all output points and does not require nonempty images on any smaller probes.
