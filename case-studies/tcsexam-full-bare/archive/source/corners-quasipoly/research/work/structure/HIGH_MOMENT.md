# Difference-convolution moment decomposition

Let A,B⊆G be nonempty, with normalized densities a,b, and h(d)=E_x μ_A(x)μ_B(x+d). For integer p≥1 and t=(t₁=0,t₂,...,t_p), let A_t=⋂ᵢ(A−tᵢ), B_t=⋂ᵢ(B−tᵢ). Changing variables x_i=x+t_i in the pth power gives exactly
h(d)^p = (ab)^(-p) E_t [ μ(A_t) μ(B_t) (μ_{A_t} ∘ μ_{B_t})(d) ],
with zero contributions from empty sets.

If ||h||_p≥1+ε, choose S={d:h(d)>1+ε/2}. Then the h^p distribution outside S has mass ≤((1+ε/2)/(1+ε))^p. Also under the convex decomposition, the total weight of terms with either μ(A_t) or μ(B_t) below η(ab)^p is at most η, since each other density is ≤1 and E h^p≥1. Thus large power chooses a pair of nonempty intersections of translates of size ≥η(ab)^p |G| whose difference lies in S with probability near 1. For example take p≥C ε^(-1) log(1/η) and then one term has conditional failure ≤2η/(1−η).

This only addresses one-variable additive convolution, but the exact same change of variables applies to a mixture h(d)=E_z E_x μ-type_A(z,x) μ-type_B(z,x+d) by allowing all the p choices of z independently. In the mixture case A_t and B_t intersect the horizontal fibers selected by z_i with shifts t_i. All terms still use one common t and an honest mixture. This part is useful because one can smooth the bounded indicator 1_S with absolute constant tolerance instead of smoothing a raw small-density convolution with exponentially small tolerance.

Next mathematical obligation: identify an h naturally tied to the corners deficit whose high-value S yields a density increment on an admissible common group region. An arithmetic h with known access to S on dense differences is not sufficient unless the transfer controls the original A.

## Conditional use of a bounded-set almost-periodicity lemma

Suppose C,D are selected intersections of translates, both densities ≥e^(−K'), and E_{c∈C,d∈D} 1_S(d−c)≥1−η. Set F(z)=E_{c∈C}1_S(z−c). Choose q≥K', so ||μ_D||_(q/(q−1))≤e. Sampling for the convolution F then asks only for an absolute error ≤η/(C q) per subsequent operation. More precisely, if T gives ||τ_t F−F||_q≤σ for every t∈T−T, then g=F*(μ_T∘μ_T)^{*m} satisfies ||g−F||_q≤mσ. If H annihilates Spec_{1/2}(μ_T), the Fourier contributions to g−g*μ_H from outside Spec have magnitude ≤2^(−2m) Σ|hat μ_C · hat 1_S|≤2^(−2m)e^(K'/2). Thus choose m=O(K'+log 1/η) before choosing σ=Θ(η/m), with no circular dependence on T density. We obtain ||F−F*μ_H||_q≤2mσ+2^(−2m)e^(K'/2), giving E_{c,d,h} 1_S(d−c−h)≥1−2η.

Consequently some coset of H has S density at least 1−2η. The mean of the original normalized convolution h on that coset exceeds 1+ε/4 if η≪ε. Since averaging h over a coset gives an average over c∈A of a relative B density on a translated coset, some coset has B density at least (1+ε/4) b. The same reasoning gives a coset gain for A, though the two favorable cosets might not be paired.

This is an additive convolution density increment, conditional on carrying out standard sampling and large-spectrum dimension arguments. The main corners gap remains finding an appropriate difference-convolution and retaining the common incidence structure.
