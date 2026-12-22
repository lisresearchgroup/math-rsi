# Relative rectangle increment under simple reference moments

This lemma combines cap-free signed high-moment comparison, adaptive second-side extraction and a diagonal size gate. All hypotheses are on the same reference S and law M. Reference moment and cut-mixing acquisition remains a separate arithmetic obligation.

## Statement

Let G have finite order and let Ω be its additive triples z=x+y. Let M,S be probability measures on Ω with equal marginals μ_X, μ_Y, μ_Z. Each associated pair kernel m_ij or s_ij is their pair density against μ_i⊗μ_j, so the row and column integrals equal 1. Assume M is supported on a corner-free set, and ||dM/dS||_2≤δ^(-1) with δ∈(0,1]. Put L=log(1/δ).

Use the following parameters, all independent of the pointwise pair likelihoods. Let η=10^(-6), K=2η^(-1)δ^(-2), D=100K/99, k the least even integer ≥log_2(8/δ²), p=8k, and

w_* = 2^(2k−2)/(2(2D)^(4p)), Q=1/w_*, R=4Q, σ=10^(-3), j=ceil(2σ^(-1)(1+log K)), τ=(σ/(2R^(j+1)))².

Choose ε∈(0,1] with (2D)^(2k)(64ε)^(1/4)≤4^(−k) and (2KR)^j·2Q·(16ε)^(1/4)≤1/2. The logarithms of 1/ε and 1/τ can both be O((1+L)^3). A *simple reference moment* means integrating one s per edge in a simple multipartite graph, with all vertex positions independent in their underlying marginal spaces. Labels may coincide.

Assume the following:

- The simple reference moment of every subgraph of the complete tripartite graph on 2 X positions, 2 Y positions and k Z positions differs from 1 by at most ε.
- The moments of the two adjacent K_(2,2p) and all their subgraphs are at most 2. The moments of the three K_(4,4) are at most 2.
- The simple reference moment of every subgraph of the bipartite K_(j+2,2), with j+2 positions in X and the two in Z, differs from 1 by at most ε. Assume the same with X replaced by Y.
- K³·2^(1/8) (max_z μ_Z(z))^(1/8)≤1/100.

Then one of the adjacent pairs has a rectangle E with product marginal mass P_ij(E)≥τ and M_ij(E)>(1+σ)P_ij(E). In particular, if M(E)≤S(E)^(1−θ) for rectangles and S(E)≤(1+σ/4)P_ij(E) for adjacent rectangles of product mass ≥τ, then θ log(1/τ)≤σ/4 contradicts the conclusion. At the whole-group factor optimum the earlier marginal bound max_z μ_Z(z)≤δ^(−1/θ)/|G| gives the last hypothesis for log|G|≥L/θ+24log K+8log100+log 2.

## Diagonal size gate

Clip each m_ij by retaining it only where f_ij=dM_ij/dS_ij≤K, and call the result a_ij. Since f_ij is the conditional expectation of dM/dS, each loss is at most ||f_ij||_2²/K≤η/2. Every row and column integral of a is at most 1. Put b(t)=S(t) for t∈Ω on its positive support. Each pair uniquely determines its triple, so all three S pair point masses at t are equal to b(t).

The K_(4,4) moment of pair ij contains the nonnegative contribution where all four labels on each side are equal. This contribution is ∑_(t∈Ω) b(t)^16/[μ_i(t_i)^12 μ_j(t_j)^12] and is at most 2. Multiply the three summands to the power 1/24 each and b(t) to the power 7/8. Hölder and ∑ b=1 give

∑_(t∈Ω) b(t)^(23/8)/[μ_X(t_X) μ_Y(t_Y) μ_Z(t_Z)] ≤ 2^(1/8).

Multiplying each term by b(t)^(1/8)≤(max_z μ_Z(z))^(1/8) bounds the reference diagonal triangle count ∑ b(t)³/(μ_X μ_Y μ_Z). The a triangle count is bounded by K³ times this, because each a_ij≤K s_ij. Corner-freeness makes every triple of supported M pair points satisfy z=x+y. The clipped triangle count is thus at most 1/100.

## Large self-codegrees

Apply the proof in [CapFreeMoments.md](CapFreeMoments.md), with the following minor change to its size gate. To show M_XY(W)>1/2 on the witness set of good rows and cross-codegree ≤(99/100)²/2, first discard the relative tail of M_XY on which a_XY differs from m_XY. Its mass is at most η/2. Markov on the retained subprobability uses the clipped triangle count just bounded. The two bad-row measures are each at most 100η. The same conclusion M_XY(W)>1/2 and hence S_XY(W)≥δ²/4 follows. All later comparisons are identical. In one adjacent pair, say XZ, the product measure of

W_*={(x,x'): both rows good, E_z u_x(z)u_x'(z)>21/20}

is at least w_*. Here u_x is the row-normalized a_XZ. On W_*, the raw codegree E_z a_XZ(x,z)a_XZ(x',z) exceeds c_*=(99/100)²(21/20)>1.029.

## Adaptive second-side conversion

Write a=a_XZ and s=s_XZ. Let q(x,x')=1_(W_*)(x,x')/(μ_X⊗μ_X)(W_*), bounded by Q. Put d(x')=E_x q(x,x') and let ρ be the probability density proportional to d1_(d≥1/4) against μ_X. The retained mass is at least 3/4, so ρ≤2Q. For these x' set h_{x'}(x)=q(x,x')/d(x'). Elsewhere set h_{x'}=1. Each h integrates to 1 and is at most R. With t(x',z)=E_x h_{x'}(x)a(x,z), one has 0≤t≤R by the upper column integral of a. The fact that all retained pairs sampled by ρ(x')μ_X(dx')h_{x'}(x)μ_X(dx) lie in W_* gives

E_(ρμ_X⊗μ_Z) [a(x',z)t(x',z)] > c_*.

Suppose all rectangles of product mass ≥τ have a mass at most (1+σ) times the product mass. For a fixed x', integrate this upper bound over the level sets of h_{x'}. A level set U whose product with V has mass less than τ contributes at most min(μ_X(U),μ_Z(V))≤sqrt(τ), by the upper marginals of a. Therefore for every V⊂Z,

E_z t(x',z)1_V(z) ≤ (1+σ)μ_Z(V)+R sqrt(τ).

Taking V={t>1+2σ} shows its measure is at most R sqrt(τ)/σ. The pointwise upper bound R then yields

E_(ρμ_X⊗μ_Z) t^j ≤ (1+2σ)^j + R^(j+1)sqrt(τ)/σ = (1+2σ)^j + 1/2.

It remains to change the baseline of this moment to s(x',z)ρ(x') times the product. Write v=(x_1,…,x_j) with independent μ_X positions, F(x',v)=ρ(x')∏_l h_{x'}(x_l), H(z,v)=∏_l a(x_l,z), and V(z,v)=∏_l(1+s(x_l,z))/2. Thus |F|≤2Q R^j and |H|≤(2K)^j V. The difference of the desired moments is I=E_(x',z,v)(s(x',z)−1)F(x',v)H(z,v). First apply weighted Cauchy–Schwarz on (z,v) with weight V and expand the square in independent x',x''. Then apply unweighted Cauchy–Schwarz on (x',x'',v), using |FF'|≤(2Q R^j)². Since E V=1 by the exact column integral, one obtains

|I|^4 ≤ (2Q R^j)^4 (2K)^(4j) E_(x',x'',z,z',v)[VV' (s(x',z)−1)(s(x'',z)−1)(s(x',z')−1)(s(x'',z')−1)].

Expand the four centered factors into 16 terms with coefficients summing to zero. Expanding VV' produces a probability mixture of optional edges on the j additional X positions against the two Z positions. Each of the 16 resulting expectations differs from 1 by at most ε by the K_(j+2,2) assumption. Thus |I|≤2Q(2KR)^j(16ε)^(1/4)≤1/2. In particular E_(ρμ_X⊗μ_Z) s t^j≤(1+2σ)^j+1≤(1+3σ)^j, where the last comparison holds since jσ≥1. By Hölder under the subprobability with density aρ (its mass is at most one), and a≤K s,

E_(ρμ_X⊗μ_Z) a t ≤ K^(1/j) (E_(ρμ_X⊗μ_Z) s t^j)^(1/j) ≤ (1+σ)(1+3σ) < c_*.

This contradiction yields the rectangle. Its M mass is at least its a mass, with strict gain. The same proof applies with Y in place of X.

## What the lemma supplies

This removes absolute likelihood caps from both parts of the cut extraction and from the diagonal gate. The simple reference moments in the signed steps are needed at accuracy exp(-O((1+L)^3)), with vertex counts O(1+L). The K_(4,4) size bound is one-sided. The remaining step is to obtain these reference moment and large-cut conditions simultaneously on the same weighted maximizer or a compatible localized optimization. The moment statement alone does not establish their availability.
