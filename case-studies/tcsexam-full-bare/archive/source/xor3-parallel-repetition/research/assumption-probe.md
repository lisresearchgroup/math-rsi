# Probe of the packaged FreimanAssumption

I used the definitions in `/app/Task/Basic.lean`, the inbox instructions and deadline, and the pinned local Mathlib. This is a mathematical argument. I have not modified the official file or formalized the argument in Lean.

## The packaged assumption is true by an elementary argument

In fact, there is a constant depending only on the target modulus $m=p^k M$, independent of the finite abelian domain group. Thus the proposed contradiction routes cannot work against the stated predicate. The ingredient available in pinned Mathlib is the cardinality inequality `Finset.pluennecke_ruzsa_inequality_nsmul_sub_nsmul_add` in `Mathlib/Combinatorics/Additive/PluenneckeRuzsa.lean`. The dense graph step below is proved explicitly.

Write $B=A^n$, $D=(\mathbb{Z}/m)^n$, and $N=|B|$. The probability in Lean counts exactly the pairs $(x,y)\in B^2$ for which
$$
 f(x)+g(y)+h(-x-y)=0,
$$
divided by $N^2$. In particular, $0<\varepsilon\le 1$. In $B\times D$ take the graphs $U=\{(x,f(x))\}$, $V=\{(y,g(y))\}$, and $W=\{(-z,-h(z))\}$, each of size $N$. Put an edge between $u\in U$ and $v\in V$ if $u+v\in W$. There are at least $\varepsilon N^2$ edges.

1. Let $S$ be the neighborhood of a uniformly random vertex of $V$. An ordered pair in $U^2$ is bad if its codegree is less than $\tau N$, where $\tau=\varepsilon^3/128$. The expectation of $|S|$ is at least $\varepsilon N$, and $|S|\le N$, so $|S|\ge\varepsilon N/2$ with probability at least $\varepsilon/2$. The unconditional expected number of bad ordered pairs in $S^2$ is at most $\tau N^2$, by summing their individual inclusion probabilities. Some $S$ with $|S|\ge\varepsilon N/2$ therefore has at most $2\tau N^2/\varepsilon\le |S|^2/16$ bad ordered pairs.
2. Remove vertices with more than $|S|/4$ bad partners in $S$, keeping $P\subseteq U$ of size at least $3|S|/4\ge\varepsilon N/4$. For every $u,u'\in P$, there are at least $|S|/2$ choices of intermediate $x\in S$ with both $(u,x)$ and $(x,u')$ good. Thus at least $(\varepsilon\tau^2/4)N^3$ walks $(u,v,x,v',u')$ exist between $u,u'$. The quadruple of edge sums $(u+v,x+v,x+v',u'+v')\in W^4$ determines the walk from the fixed endpoint $u$ and determines $u-u'$ by alternating sum. Selecting one pair of endpoints for each difference gives $|P-P|\le 4\varepsilon^{-1}\tau^{-2}N=2^{16}\varepsilon^{-7}N$. In particular $|P-P|\le K|P|$ for $K=2^{18}\varepsilon^{-8}$.
3. Use the Plünnecke–Ruzsa inequality with the sets $P$ and $-P$ to obtain $|(m+1)P-mP|\le K^{2m+1}|P|$. Here multiple-set addition allows repetitions. Define $J=(mP-mP)\cap(\{0\}\times D)$. The translates $P+j$, $j\in J$, lie in $(m+1)P-mP$ and are disjoint because $P$ sits inside a graph. Consequently $|J|\le K^{2m+1}$.
4. For each nonzero $d\in D$, a uniformly random dot product $D\to\mathbb{Z}/m$ has probability at most $1/2$ of killing $d$. Indeed its value on $d$ is uniformly distributed on a nontrivial subgroup, by the homomorphism from the random coefficients with at least one detectable nonzero coordinate. With $r=\lceil\log_2|J|\rceil$ independent dot products, the union bound is $(|J|-1)2^{-r}<1$. Fix a joint hash that kills no nonzero element of $J$. One fiber of the hash on second coordinates of $P$ has size at least $|P|/m^r$. Project it to $B$, obtaining $A'$ of that size. For any equal $m$-term sums in $A'$, the difference of their graph sums is in $J$ and its second coordinate hashes to zero because both sums have the same number of terms in the same fiber. The difference is zero. This is exactly `IsFreimanHom m f A'`.
5. Explicitly, writing $L=(2m+1)\log_2 m$, the fiber has size at least $N\varepsilon^{1+8L}/(4m\,2^{18L})$. Choose $C\ge\max\{1,4m\,2^{18L},(1+8L)/m\}$. Since $\varepsilon\le1$, this implies the exact bound $\varepsilon^{Cm}|A|^n/C$ with $C$ fixed before all the later quantifiers.

The proof works for any integer order $s\ge 1$ by replacing $mP-mP$ by $sP-sP$; the hash remains in the actual output modulus. It uses no bound on the exponent of $A$.

## Tests of the proposed attack routes

- Perfect twists. Put $B=A^n$. If the strategies win with probability one, $f(x)+g(y)+h(-x-y)=0$ holds for every pair $x,y$. Subtracting the equations at $x=0$, at $y=0$, and at $(0,0)$ shows that $f-f(0)$ is additive, with $g-g(0)$ and $h-h(0)$ given by the same additive map. Thus every coordinatewise or nonlocal perfect twist preserves Freiman relations on every subset. Unequal moduli permit imperfect section twists with small Freiman subsets. The proof gives the quantitative tradeoff.
- Modulus mismatch. If $B$ is killed by $d\le m$, pad $d$ copies of two points to an equal-length $m$-term relation. A Freiman subset must then have constant $d f(x)$. This is a restriction on imperfect strategies. For perfect strategies it holds automatically by additivity. The explicit cyclic extension below shows why the restriction is useful.
- Arbitrary groups. The proof uses only the abelian group law in the domain, and hashes in the target. The `A : Type` universe is already wide enough for the finite examples considered here. The argument does not need an order or exponent for $A$.
- Quantifiers. The hypothesis on $\varepsilon$ and the probability distribution give $0<\varepsilon\le1$. A constant $C$ uniform in $n,f,g,h,\varepsilon$ is sufficient, and the construction even makes it uniform in $A$ for a given modulus. The cardinality normalization is $N=|A|^n$, the size of the first player's domain. The natural modulus and the real coefficient $p^k M$ in the exponent agree after casting.

## Direct use for cyclic carry games with uniform questions

Let $q=p^k$, $A=\mathbb{Z}/q$, and use the uniform sum-zero question distribution. Let the answer group be $\mathbb{Z}/p$, inject it into $E=\mathbb{Z}/(pq)$ by $\iota(a)=qa$, and take the standard representative section $s:A\to E$. Set the target $t$ on sum-zero triples by $\iota(t(x,y,z))=s(x)+s(y)+s(z)$. Given repeated-game strategies $f,g,h$, the transformed strategies $F=s^n-\iota^n f$, $G=s^n-\iota^n g$, $H=s^n-\iota^n h$ have precisely the same success probability in the zero-target game over $E$. The packaged parameters are exactly $(A,p,k,M=p)$.

For $x,y\in A'$, a relation comparing $q$ copies of $x$ and $q$ copies of $y$, padded to $pq$ terms by the same point, implies $qF(x)=qF(y)$. Since $q\iota=0$, this says every coordinate of $x$ and $y$ agrees modulo $p$. Hence $|A'|\le(q/p)^n$. With success $\varepsilon>0$, the packaged bound gives
$$
  \varepsilon^{C p q}\le C p^{-n}.
$$
For $n\ge 2\log_p C$ this gives $\varepsilon\le p^{-n/(2Cpq)}$. The one-round value is strictly below one. A perfect triple would make $F-F(0)$ additive and thus killed by $q$, yet $q F(1)=q\ne 0$ in $E$ and $qF(0)=0$. A repeated strategy's probability of winning any one coordinate is at most the one-round value, by fixing all other questions and averaging. This covers the finitely many small $n$ after reducing the exponential rate. The no-integer-embedding property for this distribution follows from the same perfect-twist calculation, since homomorphisms from finite groups into $\mathbb Z$ are zero.

The same Freiman upper bound works abstractly for a lift to $\mathbb{Z}/m$ whose reduction is a prescribed map on the whole uniform question group. Suppose $K\le A$ is killed by $d\le m$ and the value $dF(x)$ varies by a fixed nonzero homomorphism $K\to\mathbb{Z}/m$ along $K$-cosets (the lifted answer corrections are killed by $d$). Then inside each $K^n$-coset, $A'$ occupies at most the inverse of the image size to the $n$th power. This yields the same exponential estimate.

## Why the immediate reductions for arbitrary games fail

- The universal normalized embedding is the quotient of the free abelian group on the question differences by the subgroup generated by the differences of support incidence vectors. The no-integer-embedding hypothesis makes this finitely generated quotient finite. A target does not always define an extension of this quotient. For example, take $X=Y=Z=\{0,1\}$, full support, and $t(x,y,z)=xy\pmod2$. Fixing two variables shows every homogeneous embedding into any abelian group is constant, so the normalized quotient is trivial. The alternating rectangle at fixed $z$ has nonzero alternating target sum, which rules out any lift via an injection of the answer group into a larger group.
- Even when a target lifts, the pushed-forward question law need not be uniform sum-zero. For example take $A=(\mathbb{Z}/2)^2=\{0,u,v,u+v\}$, where $u$ is the first basis vector. Keep $(a,0,a)$ and $(0,a,a)$ for all $a$, $(a,a,0)$ for each nonzero $a$, and $(u,v,u+v)$. The edge equations identify the three normalized embeddings up to sign, force each value to be killed by $2$, and force the relation $s(u+v)=s(u)+s(v)$. The universal normalized quotient is exactly $A$. Use the first-bit carry as target; it lifts to $\mathbb Z/4$ and its restriction to the four triples on $\{0,u\}$ is imperfect by the cyclic calculation. The pushed-forward support still has only 11 of the 16 uniform sum-zero triples.
- Extending strategies arbitrarily and comparing atom weights generally gives a lower bound of the form $\delta^n\varepsilon$ for the uniform success, for a fixed $\delta<1$. A Freiman density bound $\rho^n$ then only gives $\varepsilon^{Cm}\le C(\rho/\delta^{Cm})^n$. Nothing in the package ensures $\delta^{Cm}>\rho$. In the preceding example with uniform support weights, the atom comparison gives $\delta=11/16$, and the obvious extension gives $\rho=1/2$. Already at $Cm\ge 4$ this comparison has the wrong sign.
- One Cauchy–Schwarz step duplicating the first player's question does give a two-player game with target $t(x,y,z)-t(x,y',z')$, where both triples share $x$. The new outputs are $g(y)-g(y')$ and $h(z)-h(z')$, and success is at least the square of the original success by conditioning on the first question. The derived one-round two-player game can be perfect when all pair-valued strategies are allowed. The cyclic carry example at $q=p=2$ already has this property, so this step alone misses the torsion obstruction.

## Weighted XY paths for arbitrary correlated questions

This part preserves the useful part of the dense graph argument with no assumption of pairwise independence or uniform marginal measures. It separates endpoint mixing from control of the lifted edge labels.

Write $\alpha=\mu_X$, $\beta=\mu_Y$, and restrict attention to positive marginal masses. The XY projection is connected under $\mathrm{NoZEmbedding}$. In a disconnected projection, assigning a component index to $X$, its negative to $Y$, and zero to $Z$ gives a nonconstant integer embedding. The hypothesis also excludes unused questions because an embedding can vary at an unused question while all other values are zero.

Use an alternating walk from $X$ to $Y$ and back. From $x$, draw $(y,z)$ from $\mu$ conditional on $x$. From $y$, draw $(x',z')$ conditional on $y$. Kill a traversal in the repeated walk if it fails the fixed repeated strategy. Let
$$
 M(x,y)=\frac{\sum_z\mu(x,y,z)}{\sqrt{\alpha(x)\beta(y)}}.
$$
On $n$ coordinates the unkilled matrix is $M^{\otimes n}$. Denote the killed matrix $W$, whose numerator sums only winning triples and whose denominator uses the tensor marginal measures. Its transpose gives the reverse killed walk after conjugating by the square roots of the marginals. Let $a=\sqrt{\alpha^{\otimes n}}$, $b=\sqrt{\beta^{\otimes n}}$. Both are unit vectors, and $a^{\mathsf T}Wb=\varepsilon$, where $\varepsilon$ is the original repeated strategy's success. For any positive integer $L$,
$$
 a^{\mathsf T}(WW^{\mathsf T})^L a
 \ \ge\ (a^{\mathsf T}WW^{\mathsf T}a)^L
 \ \ge\ \varepsilon^{2L}.
$$
The first inequality is Jensen on the eigenvalues and the second is Cauchy–Schwarz. This is a lower bound for surviving all $2L$ traversals, with $X_0$ drawn from $\alpha^{\otimes n}$. No edge-density normalization by $|X||Y|$ is needed.

Define $k_{L,n}(x,x')$ to be the killed $2L$-step probability from $x$ to $x'$, divided by $\alpha^{\otimes n}(x')$. It is symmetric with respect to the endpoint indexing and bounded above by the corresponding unkilled density. The one-letter $X$-to-$X$ chain has normalized matrix $MM^{\mathsf T}$. Its eigenvalue $1$ is simple by XY connectivity, and all other eigenvalues are in $[0,1)$, because the square-root-normalized bipartite averaging operator is contractive and equality forces constant values along connected edges. Thus for any $\eta>0$ one can fix $L$, independent of $n$ and the strategies, such that the one-letter $2L$-step endpoint density is at most $1+\eta$ everywhere. In particular $0\le k_{L,n}\le (1+\eta)^n$. The pair graph with an edge wherever $k_{L,n}(x,x')\ge\varepsilon^{2L}/2$ has $\alpha^{\otimes n}$-weighted density
$$
 \delta\ \ge\ \frac{\varepsilon^{2L}}{2(1+\eta)^n}.
$$

The neighborhood and codegree proof in the first section works for this graph with both vertex measures $\alpha^{\otimes n}$. For a random right vertex, the expected left neighborhood mass is $\delta$. The expected weighted mass of bad pairs in it is at most $\tau$ when bad means weighted codegree $<\tau=\delta^3/128$. The identical averaging and removal steps give a subset $P$ of endpoint mass at least $\delta/4$. Every pair $u,u'\in P$ has weighted four-path mass at least $\delta\tau^2/4$ in the good pair graph. Composing the underlying kernels therefore gives
$$
 k_{4L,n}(u,u')\ \ge\
 \left(\frac{\varepsilon^{2L}}2\right)^4\frac{\delta^7}{2^{16}}.
$$
The repeated walk length is $8L$, and all constants in the exponent of $\varepsilon$ are independent of $n$. The base of the additional endpoint-mixing loss can be made arbitrarily close to one by choosing $L$ first. For a hypothetical sequence with $-\log\varepsilon=o(n)$, the entire endpoint argument yields arbitrarily small exponential rates. If actual subexponential losses alone are wanted along such a sequence, one can let $L$ grow sufficiently slowly that $L\log(1/\varepsilon)=o(n)$.

There is also a closed-cycle form. The mass of the normalized weighted $2L$-cycle with every edge winning, before normalizing the cycle law, is $\operatorname{tr}((WW^{\mathsf T})^L)\ge\varepsilon^{2L}$. The unconditioned normalization is $\kappa_L^n$, where $\kappa_L=\operatorname{tr}((MM^{\mathsf T})^L)\to1$. In a winning cycle the alternating sum of the lifted $X$-answers is the alternating sum of the targets since the $Y$- and $Z$-strategy values cancel if the cycle is taken in the YZ projection. Using the XY projection gives the corresponding test on the $Z$-strategy. The normalized cycle law thus gives an explicit many-input test with success at least $\varepsilon^{2L}/\kappa_L^n$. It is a correlated path law, and the bound alone does not turn it into the uniform three-input test of the package.

## The remaining label-entropy issue is real

Suppose the successful-edge labels admit an additive representation $U(x)+V(y)=w(x,y,z)$; the lifted vertices can include the strategy answers. For example, a zero-target lift can use a label determined by the lifted third-player vertex. In an even XY path, the alternating sum of its edge labels is $U(x_{\mathrm{start}})-U(x_{\mathrm{end}})$, with the signs starting positive. As sets of label words the fibers for distinct differences are disjoint. To turn the endpoint result above into a difference-set bound, one still needs each such fiber to carry appreciable mass under **one common reference word law**.

More precisely, suppose the unkilled length-$8L$ label law $P(\cdot\mid u)$ from every $u$ in the selected set is bounded by $D_n Q(\cdot)$ pointwise for a common probability $Q$. If $k_{4L,n}(u,u')\ge k_*$, then the word fiber for $U(u)-U(u')$ has $Q$-mass at least $k_*\alpha^{\otimes n}(u')/D_n$. Choosing one endpoint pair for each difference gives
$$
 |U(P)-U(P)|\ \le\ \frac{D_n}{k_*\min_{u\in P}\alpha^{\otimes n}(u)}.
$$
Under uniform questions and uniform source-independent edge-label words, $D_n=1$ and this reproduces the crucial common-counting step in the dense sum-zero proof. Endpoint mixing says nothing about $D_n$.

In fact, for a one-letter word $w$, write $P_1(w\mid x)$ for the path word law from $x$. The least domination constant over all starting tuples for $n$ independent walks is exactly
$$
 \left(\sum_w\max_x P_1(w\mid x)\right)^n.
$$
Indeed the pointwise maximum forces this much total mass, and the normalized pointwise maximum attains the bound. If the first word label has different distributions at two starting questions, the sum is bounded away from $1$ independently of path length by the corresponding sum for the first label. Positive correlation between $X$ and the first observable $Z$ suffices when the label contains $Z$. No-Z does not imply independence of $X$ and $Z$.

There is an information-theoretic obstruction even to taking only a starting set of subexponential marginal mass or conditioning on all-win events of subexponential probability. Let $J$ be a memoryless one-letter law of $X_0,W_1$, with $W_1$ the first observable label and $I_J(X_0;W_1)>0$. If a new joint law $R_n$ on the two vectors satisfies $D(R_n\|J^{\otimes n})=o(n)$, then
$$
 I_{R_n}(X_0^n;W_1^n)=n I_J(X_0;W_1)+o(n).
$$
To see this, the sum of the divergences of the one-coordinate marginals is at most the full divergence. Their mean total variation from the one-letter law tends to zero, and all laws are supported on its finite support. The expected negative log likelihood under the product law is therefore $nH(J)+o(n)$. Subtract the full divergence and apply the same argument to the two projections to get the claimed mutual information. Conditioning an iid walk on an event of probability $\exp(-o(n))$ gives precisely this small divergence after projecting to its start and first label. If the conditional word laws are all dominated by $D_n Q$, then
$$
 \log D_n \ \ge\ 
 I_{R_n}(X_0^n;W_{\mathrm{word}}^n)+D((R_n)_{W_{\mathrm{word}}^n}\|Q)
 \ \ge\ n I_J(X_0;W_1)+o(n).
$$
This rules out subexponential domination even on those conditioned path ensembles. It does not rule out other comparisons that discard labels, use only an alternating-sum statistic, or remove the predictable information before counting.

## An absolute small-difference-set conclusion is false on arbitrary sparse supports

Take $X=\{0,1\}\subset\mathbb Z/3$, $Y=Z=\mathbb Z/3$ and all six triples with $x+y+z=0$, with uniform weights. There are no integer embeddings. Comparing the $x=0$ and $x=1$ edge equations makes the increment of the $Y$-map under a cyclic shift constant. Its threefold sum is zero, so the increment vanishes in $\mathbb Z$, after which all maps are constant. The same calculation into arbitrary abelian groups gives the normalized universal quotient $\mathbb Z/3$, with the first question encoded as the two-point subset. This example works at success one with target zero.

For any $P\subseteq\{0,1\}^n$ of relative density $d$, let $U,V$ be independent uniform points of the entire binary cube. The difference $U-V$ in $(\mathbb Z/3)^n$ has independent coordinates distributed as $0,\pm1$ with probabilities $1/2,1/4,1/4$. For $0<\theta<1/2$, its Hamming weight is at least $\theta n$ except with probability $\exp(-\Omega_\theta(n))$, by the elementary exponential-moment bound for a binomial. Each point of weight at least $\theta n$ has probability at most $2^{-(1+\theta)n}$. Since $\Pr[U-V\in P-P]\ge d^2$, this gives
$$
 |P-P|\ \ge\ 
 \bigl(d^2-\exp(-\Omega_\theta(n))\bigr)\,2^{(1+\theta)n}.
$$
In particular $d=\exp(-o(n))$ forces exponentially large doubling, even though the questions have no integer embeddings and the zero strategy is perfectly winning. The same lower bound applies to the lifted graph of any strategy on $P$, by projecting graph differences to question differences. It is independent of the target. An imperfect target on the same support is the carry in the extension $\mathbb Z/9\to\mathbb Z/3$, with answers in its order-three kernel. A perfect lifted triple would make the $Y$-increment under the cyclic shift equal up to sign to $F(1)-F(0)$, whose triple is nonzero in $\mathbb Z/9$, a contradiction.

Thus a generalization that promises a dense lifted graph subset with $|P-P|\le \exp(o(n))|P|$ cannot be the universal intermediate target. Counting vertical differences at fixed projected difference would be a genuinely weaker goal and is enough for the hashing step. The path argument above does not bound these fibers. For example, concatenating $m$ independently conditioned endpoint pairs still charges an end marginal for every pair. Conditioning the joint word law on a single zero total projected difference does not by itself supply a cancellation for all those charges. The disjoint-word counting argument gives no separate estimate on how many vertical sums occur above a fixed projected sum. A transfer to the uniform sum-zero inverse or a relative vertical-fiber bound remains missing for arbitrary support.

## Conditioning on a base difference gives a relative estimate

There is one endpoint charge that can be removed without a counting hypothesis. Suppose the question part of the lifted vertex is an injective map $\lambda:X\to A$. Suppose also that the base projection of the label word has alternating sum $\lambda(u)-\lambda(v)$ on every path from $u$ to $v$, while the lifted projection has alternating sum $U(u)-U(v)$ on every all-winning path. The lifted word must be computable from the observed path labels and the fixed strategies, independently of the starting vertex. For a fixed base difference $r\in A^n$, conditioning the unkilled walk from $u$ on base difference $r=\lambda^n(u)-\lambda^n(v)$ is exactly conditioning on endpoint $v$, whenever the pair exists. On these bridges the conditional probability of an all-winning path is
$$
 \frac{k_{4L,n}^{\rm win}(u,v)}{k_{4L,n}^{\rm base}(u,v)}
 \ \ge\ \frac{k_*}{(1+\eta)^n}
$$
for the extracted pairs, using the bound at walk length $8L$. The end marginal has canceled. Consequently, if the bridge word law for all such starts is dominated by $D_{n,r}$ times a common reference law, the number of lifted differences above $r$ is at most $D_{n,r}(1+\eta)^n/k_*$. One obtains this by choosing one pair for each distinct lifted difference and counting the disjoint word fibers under the common bridge reference.

The remaining $D_{n,r}$ can still have an exponential lower bound at a fixed base difference. For a concrete example use the full sum-zero law on $\mathbb Z/3$, but give $(0,0,0)$ a larger weight than the other eight edges, all of which have equal positive weights. Its support has no integer embeddings. Start the XY walk at $x$, require it to finish at $x-1$, and observe the first $Z$-label. At any fixed $x$ the conditional law of this label converges, as the walk length grows, to its one-step law given $x$. Indeed, after the first traversal from $x$ to $y$, the long remaining transition probability into $x-1$ tends uniformly in $y$ to $\alpha(x-1)$. The limiting first-label laws at $x=0$ and $x=1$ differ. The same is true for any sufficiently long fixed bridge. With vector base difference $r=(1,\ldots,1)$ the conditional paths factor coordinatewise for every start, giving the same pointwise-maximum lower bound on the common reference constant. Thus ordinary bridge mixing alone does not recover the uniform argument, even for the first-order relative fiber. Higher vertical fibers in $mP-mP$ also require controlling the union over all sequences of projected differences summing to zero. A bound for one fixed $r$ does not handle that union.

One might try to discard the informative first and last labels or rotate a closed path until its start is nearly independent of the word statistic. Discarding edges loses the identity for the original endpoint difference. Rotating a closed path by the same even number of slots in all coordinates preserves the alternating sum of repeated strategy outputs, but coordinate-specific rotations generally do not. In the latter case each edge slot can present a different whole input to the strategy. Thus one cannot use the coordinatewise mixing of the bare walk to justify that transformation of the lifted word.

## Two further exact transfers for arbitrary input distributions

**Mixtures.** If a probability measure $\nu$ on questions is supported inside $\mathrm{supp}(\mu)$, choose $0<\gamma\le1$ with $\mu\ge\gamma\nu$ atomwise. The mixture representation $\mu=\gamma\nu+(1-\gamma)\mu'$ supplies iid flags in the repetition. Condition on their locations and all questions at the $\mu'$ positions. A repeated strategy's chance of winning on the $\nu$ positions is bounded by the value of the corresponding $\nu$-repetition, since the other local questions can be hardcoded. If the subgame on $\nu$ has value at most $r^j$ for $j$ rounds, then the original $n$-round value is at most $(1-\gamma+\gamma r)^n$. This transfers the uniform carry result to any game containing such a subgame with compatible targets, without paying the atom-comparison factor on every round. It cannot use a uniform carry law with support missing from $\mu$.

**Two-player difference game.** The earlier shared-first-question construction gives an exponential bound for every arbitrary support on which one of the resulting two-player games has imperfect value. For completeness, with answers in a finite abelian group $D$, a connected two-player game with possibly random target defines, for every character $\chi$, a normalized matrix
$$
 M_\chi(y,z)=
 \frac{\sum_a \nu(y,z,a)\chi(-a)}
      {\sqrt{\nu_Y(y)\nu_Z(z)}}.
$$
Its Euclidean operator norm $s_\chi$ is at most one by Cauchy–Schwarz. Equality requires a unit-phase solution for the labels $\chi(a)$ on the entire connected support, by equality in the same inequality and propagation of magnitudes along the graph. An inconsistent game has a nonzero alternating target sum on a closed walk in its bipartite multigraph, since otherwise potentials can be defined by path integration. A separating character gives $s_\chi<1$. Character expansion of the all-coordinate acceptance probability and multiplicativity of Euclidean operator norm on tensor products give the repeated bound $(|D|^{-1}\sum_\chi s_\chi)^n$. If the difference game is disconnected and imperfect, use one imperfect component and the mixture transfer. Taking the square root gives a bound for the original three-player game. The cyclic carry witness at $p=q=2$ gives a perfect difference game. With $d=y+y'=z+z'$, its difference target is $d(1+y+z)$ in $\mathbb Z/2$, solved by the two outputs $d(1+y)$ and $dz$.

## The weighted argument closes with start-independent labels

Use any bipartite projection in the weighted path result, with uniform marginal on the endpoint side. Write $N=|X|^n$ for its repeated domain size in the notation of that result. Suppose the lifted edge identity holds on success and the entire word law of the observable labels is independent of the starting vertex. This is automatic if each traversal, in either direction, draws its label from the same fixed law independently of the current state. The law can be nonuniform. The lifted label may be a deterministic function of the full repeated observable label and its player's repeated strategy.

Let $P$ be the endpoint set, and $U(P)$ its lift, where $U(x)=(\lambda^n(x),F(x))$, with $\lambda$ injective and $F(x)\in(\mathbb Z/m)^n$. Then
$$
 |P|\ge N\delta/4,\qquad
 |U(P)-U(P)|\le N/k_*.
$$
The first inequality is the weighted path lemma. The second counts words under the start-independent law, using the mass $k_*/N$ for a fixed pair. Hence the lifted graph has a difference ratio at most
$$
 K=\frac{4}{\delta k_*}
 \ \le\ 2^{30}\varepsilon^{-24L}(1+\eta)^{8n}.
$$
Applying the same Plünnecke–Ruzsa and vertical hash steps as in the dense argument, with $B_m=(2m+1)\log_2m$, gives an order-$m$ Freiman subset of density at least
$$
 \frac{\varepsilon^{(2+24B_m)L}}
      {8m\,2^{30B_m}(1+\eta)^{(1+8B_m)n}}.
$$
The density here is relative to the endpoint question domain. This extends the proof of the packaged assumption to other input laws.

For an explicit application let $A=\mathbb Z/q$, $q=p^k$, and choose any nonempty $S\subseteq A$ such that $S-S$ generates $A$. Draw $x$ from any law of full support on $S$, draw $y$ uniformly and independently from $A$, and put $z=-x-y$. Use the cyclic carry target in $\mathbb Z/p$ from $\mathbb Z/(pq)\to A$. The YZ projection has uniform marginals. At either end of any traversal from $Y$ to $Z$ or back, $x$ has the same fixed law on $S$, and the other endpoint is determined. Its two-step walk moves by differences of two independent labels in $S$; it is connected by the generating hypothesis. In this orientation the lifted word is the sequence of values of the transformed first strategy at the $x$-labels, with a sign change to fit the edge-sum convention. Its law is start-independent, even for fully nonlocal repeated strategies. Use the preceding conclusion on the second player's lifted graph with endpoint domain $A^n$.

Every Freiman subset for the lifted second strategy lies in a single residue class modulo $p$ in each coordinate, by the $q$-copy relation used for uniform carries. Its density is at most $p^{-n}$. Choose $\eta>0$ with $(1+\eta)^{1+8B_{pq}}<p$ and then fix the mixing length $L$. Combining the two bounds gives
$$
 \varepsilon^{(2+24B_{pq})L}
 \ \le\ 8pq\,2^{30B_{pq}}
       \left(\frac{(1+\eta)^{1+8B_{pq}}}{p}\right)^n.
$$
The base is strictly below one. This gives a bound with a positive exponential rate for all sufficiently large $n$, which also forces the one-round value below one by product strategies. The usual one-coordinate upper bound then absorbs the finitely many small $n$. In particular this proves exponential decay for the six-edge imperfect carry example above using the YZ projection instead of the XY projection. It also works when the label set is a proper generating subset and the verifier never samples the missing sum-zero edges.
