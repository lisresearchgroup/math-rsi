# Same-marginal arm replacement from weighted rank

Let G=F_p^d, Ω={(x,y,z):x+y=z}, U the uniform law, and P a probability law on a corner-free A⊂Ω, with deficit a=D(P||U). Fix any subgroup H of dimension k≥ceil(300(a+1)), k≤d. There is a randomized choice of a shift v∈H conditional on the base e=(x,y)∼P with these properties:

- v≠0 with probability at least 3/4.
- The law Q of a uniformly selected horizontal or vertical arm has the same x, y and z marginals as P.
- Q(A^c)≥3/8 and H(Q)≥H(P)−k log p, with H denoting Shannon entropy here.

Consider the compact convex set of expected marginal differences from all shift kernels with nonzero shift probability at least 3/4. A linear payoff on the marginal vectors has the form of a score φ(x,y)=a_X(x)+a_Y(y)+a_Z(x+y). The [weighted rank lemma](../resume_newbridge/ProductRankHoles.md) bounds by 4 exp(−k/50) the U-mass of bases at which all nonzero H-shifts strictly decrease the mean arm score. Binary relative entropy bounds their P-mass by 1/4. On the other bases choose a nonzero shift whose mean arm score is at least the base score. At exceptional bases choose the zero shift. This kernel is feasible with nonnegative payoff. Such a choice for every linear payoff implies by convex separation that zero belongs to the marginal difference set.

Each nonzero shift has a missing arm. For either fixed orientation the arm and one element of H determine the base, so the conditional entropy of the base given the arm is at most k log p. Entropy concavity gives the claimed bound for Q.

For a maximum-entropy reference S with those marginals, mix R=(1−t)P+tQ. Put b=Q(A^c)≥3/8. The mixture-component mutual information is at least tb log(1/t): outside A the component is certainly Q, whose prior probability is t. Consequently H(S)−H(P)≥H(R)−H(P)≥t(b log(1/t)−k log p). Taking t=exp(−(k log p+1)/b) yields a gap of at least t. This remains exponential in k. A replacement coupling with entropy loss only O(log k) would substantially improve the rate and has not been obtained.
