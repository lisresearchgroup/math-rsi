# High-moment transfer without absolute pair caps

Let X,Y,Z be finite probability spaces with product baseline. The reference pair kernels s_XY, s_XZ, s_YZ are nonnegative and have every row and column integral 1. Write m_ij for the analogous kernels of a law M with the same marginals. Assume on the three-coordinate additive surface that the reference law S and M satisfy ||dM/dS||_2 ≤ δ^(-1), and put L=log(1/δ). The marginal kernel representation is obtained by conditional expectation, so ||dM_ij/dS_ij||_2≤δ^(-1).

Here is a conditional cap-free replacement for the moment-transfer step of the previous spectral witness. Its assumptions test only simple graphs of size O(L). They do not impose a pointwise cap on any s_ij. A *simple reference moment* of a tripartite graph means the integral of the product of one s_ij for each edge, with all distinct vertex positions sampled independently in the corresponding spaces. Repetitions of sampled values are allowed. Missing edges have factor 1.

Let η=10^(-6), K=2η^(-1)δ^(-2), D=100K/99, k the least even integer ≥log_2(8/δ^2), and p=8k. Assume the following.

1. Every subgraph of the complete tripartite graph on 2 X positions, 2 Y positions and k Z positions has simple reference moment within ε of 1. It is enough to require ε≤1 and (2D)^(2k)(64ε)^(1/4)≤4^(-k).
2. Every subgraph of each adjacent bipartite K_(2,2p) has reference moment at most 2.
3. With a_ij=m_ij restricted to the event dM_ij/dS_ij≤K, one has E_(x,y)~M_XY E_z a_XZ(x,z)a_YZ(y,z)≤1/100. In the corner-free case only the true completion contributes. A size bound using a crude absolute cap may be used here without changing any cut sizes in the proof. For example, if both adjacent s kernels are at most C then it suffices that (KC)^2 max_z μ_Z(z)≤1/100.

For one adjacent pair, say XZ, there is a good row x and a set X' of good rows of measure ≥exp(-O((1+L)^2)) such that E_z u_x(z)a_XZ(x',z)> (99/100)(21/20) for every x' in X'. Here a row is good if its a integral is ≥99/100 and u_x is its normalized a row. In particular there is a large first-side cut witnessing an excess with a nonnegative mean-one row test on Z. This only controls the mass of the first side. It does not establish a large two-sided rectangular increment.

## Signed comparison of high moments

Cauchy–Schwarz gives M_ij mass ≤δ^(-2)/K=η/2 above the relative threshold. The bad rows have marginal measure ≤100η. Set u_x=a_XZ(x,.)/E_z a_XZ(x,z) on good rows and 1 elsewhere. Define v_y similarly. Put C(x,y)=E_z (u_x-1)(v_y-1). On the set W where both rows are good and their a-codegree is at most (99/100)^2/2, one has C≤−1/2. Hypothesis 3 and the two marginal bad-row estimates give M_XY(W)>1/2. Hence S_XY(W)≥δ²/4 by the assumed L² bound. Since k is even, E_(S_XY) C^k ≥ 2·4^(-k).

Write w=(z_1,…,z_k), F(x,w)=∏_l(u_x(z_l)-1), H(y,w)=∏_l(v_y(z_l)-1). Use reference majorants U(x,w)=∏_l(1+s_XZ(x,z_l))/2 and V(y,w)=∏_l(1+s_YZ(y,z_l))/2. Then |F|≤(2D)^k U and |H|≤(2D)^k V. The desired signed transfer is I=E_(x,y,w)(s_XY(x,y)-1)F(x,w)H(y,w). Let r=s_XY−1 and B=(2D)^k. First apply Cauchy–Schwarz on (y,w) with weight V. After squaring one obtains

|I|² ≤ B²(E V) E_(y,w) V(y,w) |E_x r(x,y)F(x,w)|².

Expand the square introducing x', and then apply weighted Cauchy–Schwarz on (x,x',w) with weight U(x,w)U(x',w). The result is

|I|⁴ ≤ B⁸(E V)² E[UU'] · E_(x,x',y,y',w) [UU'VV' r(x,y)r(x',y)r(x,y')r(x',y')].

Every weight U or V is strictly positive, so these uses of weighted Cauchy–Schwarz involve no exceptional undefined ratios. The identities E V=1 and E[UU']≤1+ε follow from exact row normalization and the upper simple moments. In the final expectation, expand the four signed factors. The 16 coefficients sum to zero. Expanding the padded edge products amounts to taking a probability mixture of optional-edge simple reference moments, each within ε of 1. Thus the final expectation is at most 16ε. In particular |I|≤B²(32ε)^(1/4)≤4^(-k). Therefore E_(μ_X⊗μ_Y) C^k≥4^(-k). This uses neither signed rectangle discrepancy nor an absolute bound on s_XZ,s_YZ.

## Extract a large first side

Use F,H again, now integrating with independent x,y. Cauchy–Schwarz in w gives that one centered self-codegree has k-th moment at least 4^(-k). Its moments of every integer order are nonnegative because each moment is a w-average of a square. Say this self-codegree is K_u(x,x')−1 with K_u(x,x')=E_z u_x(z)u_x'(z). By the binomial term of degree k, E K_u^p≥binom(p,k)4^(-k)≥2^k. The upper K_(2,2p) moments, using u_x≤2D(1+s_XZ(x,.))/2, give E K_u^(2p)≤2(2D)^(4p). The bound (21/20)^(8k)≤2^(k−1) holds for k≥4. Cauchy–Schwarz now yields

Pr(K_u>21/20) ≥ 2^(2k−2) / [2(2D)^(4p)].

On this event neither row is bad, since the row normalized to 1 has codegree exactly 1 with any normalized row. Averaging selects x and X' of the stated size, and a_XZ(x',.)≥(99/100)u_x' on good rows.

## Remaining issue

Set U_*(z)=E_{x'∈X'}a_XZ(x',z). It is pointwise at most 1/μ_X(X') by the exact upper column mass of the truncated law. Its mean against u_x μ_Z exceeds 1.03. Hence the set where U_* exceeds 1.015 has u_x μ_Z mass exp(-O((1+L)^2)). This does not give a lower bound for its μ_Z measure without controlling the reference row u_x. The test depends on x through X'. Mixing on fixed rectangles would control mass averaged over a large set of x for a fixed Z', and does not directly apply to this adaptive test. The reference-moment hypotheses also remain unproved on a suitable maximizer. Thus the cap-free result closes the signed high-moment comparison and the extraction of a first-side cut, while the adaptive second-side step and arithmetic acquisition of the stated reference moments remain open.
