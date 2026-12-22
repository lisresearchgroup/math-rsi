# Correction-chain proof candidate

This independently derived argument is formalized in /app/Task/Basic.lean.

Take n≥2, d=d0>0. For each u order its triples and order each triple as
(a(u,e),b(u,e),v(u,e)), e∈[d]. Each of the three row functions is injective.
The correction gives g(u)+g(v)=g(a)+g(b) for coordinate linear forms g.
A triple containing u is compatible with this identity and row injectivity.

## Samples and densities

Set r=ceil(log₂ n), ℓ≥8(r+1)n/d, and ρ=n/(ℓd).
A state has r layers, each an ordered ℓ-tuple of coordinates. Independently
draw a uniform choice e_j, slot h_j and raw layer U_j at each step.
Set u_0=u, u_j=v(u_(j−1),e_j). Left and right tuples overwrite slot h_j
with a(u_(j−1),e_j) and b(u_(j−1),e_j) respectively. The right endpoint
carries u_r. Label tuples by sums of coordinate linear forms and add g(u_r)
on the right. For each draw the two labels sum to g(u). Use the systematic
root of each message bit.

Let score(a,A) be (n/ℓ) times the count of a in A. Overwriting a uniform slot
of a uniform layer gives this density relative to uniform. Its mean is 1.
For two scores, two selected slots differ with probability 1−1/ℓ, giving
independent uniform letters. If they coincide, contribution is n·[a=a′].
The mean product is 1−1/ℓ+(n/ℓ)[a=a′].

For either side function s, let P_j(u;A,t) be the j-layer path density against
uniform tuples A and counting terminal t. It obeys P_0(u;(),t)=[u=t] and
P_(j+1)(u;A,t)=E_e score(s(u,e),A_0) P_j(v(u,e);A_tail,t).
Its mass E_A Σ_t P=1. Put L_j=Σ_t P_j. The left reference is a uniform
tuple. On the right, put F_j=E_u P_j for the right side and define
R_0=1/n and R_(j+1)(A,t)=[F_j(A_tail,t)+(j+1)R_j(A_tail,t)]/(j+2).
This is a positive law, sampled with j+2 uniform options. Option 0 is a
raw first layer and a full suffix walk starting at a uniform head. Each
other option uses a raw first layer and one option of the prior mixture.

## Mixed moments

For all starts u,w, E_A L_j(u;A)L_j(w;A)≤(1+ρ)^j. Expand two independent
choices in the first layer and apply the product score estimate. For every
first choice at most one second choice uses the same side coordinate,
so the extra factor is at most ρ. The base is 1.

For right densities, B_j(u,w)=E_A Σ_t P_j(u)P_j(w)/R_j is at most
(j+1)(2n/d+nρ^j) if ρ≤1/2. The base is ≤n. Expand two independent
choices and average the first-layer scores. For their unit term, successor
injectivity bounds the first choice's averaged suffix density by (n/d)F_j.
Use R_(j+1)≥F_j/(j+2) to cancel F_j. The other suffix density integrates
to 1, so this contributes at most (j+2)n/d. For the equal-side term use
R_(j+1)≥(j+1)R_j/(j+2) and at most one second choice per first choice,
giving coefficient ρ. The total bound is
(j+2)n/d + ρ(j+2)/(j+1)·(j+1)(2n/d+nρ^j), as required.

## Integer vertex copies

Let Ω consist of all path draws padded with a uniform mixture index in
[r+1] and a uniform head. All four endpoint maps act on this same Ω.
Discard a sample if its marginal multiplicity on either side is greater
than M times its reference multiplicity. These tests are L_r > M and
P_r > M R_r. The bad fractions are respectively at most E L_r²/M and
B_r(u,u)/M, by bounding marginal mass on bad endpoints pointwise.
For r=ceil(log₂ n) and ρ≤1/(8(r+1)), nρ^r≤1 and (1+ρ)^r≤2.
An integer M≥8(r+1)(2n/d+1)+16 retains at least half the samples.

Let new vertices be (Ω × [M]) ⊔ (Ω × [M]), labeled by the appropriate
reference endpoint of the sample. Independently per side and endpoint,
assign each retained sample to a distinct copy of one reference sample
with that endpoint. The capacity test gives exactly the required finite
fiber injection. Their images form a matching of size at least |Ω|/2 for
each root, and the decoded bit is the corresponding original message bit.
The supplied 2-LDC estimate gives k≤8M log₂(2|Ω|M).

Choose ℓ and M as O((r+1)(n/d+1)) positive integers. The sample size is
(r+1)n d^r ℓ^r n^(rℓ). As d≤n and d≥1, the logs of ℓ,M,r+1 are O(log n).
Thus M log₂(2|Ω|M) is O((log n)^4(n/d+1)^2), within the required
O((log n)^8/δ²) since d≥δn and δ≤1.

## Formal status

The submitted source uses C=10000000. The two Task modules built
successfully and the separate export audit printed only the three permitted
standard axioms. See [Verification](VERIFICATION.md).
