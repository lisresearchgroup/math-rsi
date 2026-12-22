# Shared chain interfaces

Use a finite nonempty head type V (ultimately Fin n) and finite nonempty
choice type D (ultimately Fin d). A fixed choice per row gives two sides
a,b : V → D → V and successor next : V → D → V, separately injective in
D for fixed head. Sides never need be disjoint from the head. Every choice
satisfies g(u)+g(next u e)=g(a u e)+g(b u e). The shared emitted side for a
moment analysis is a generic side : V → D → V, applicable independently
to a and b.

Independent layers are vectors Fin r → (Fin ℓ → V). Split using
Fin.cases/Fin.cons and Fin.tail, or equivalent first-factor finite
equivalence. Let layerScore a A = |V|/ℓ * number of slots equal to a.
Average under a uniform layer is 1, and average of two scores is
(1−1/ℓ)+(|V|/ℓ)·[a=a′] ≤ 1+(|V|/ℓ)·[a=a′].
Use Finset.expect on univ (notation 𝔼 within BigOperators if desired);
see Mathlib/Algebra/BigOperators/Expect.lean and its Order counterpart.

Chain density recurrence P_0(u,A,t)=[u=t] and
P_(r+1)(u,A,t)=avg_e (score (side u e) (A 0) *
                       P_r(next u e,Fin.tail A,t)).
This is density relative to uniform A and COUNTING t. Define F_r as avg_u
P_r. R_0(t)=1/|V|. R_(r+1)(A,t)=(F_r(Fin.tail A,t)+(r+1)*R_r(Fin.tail A,t))/(r+2).
This is mixture of r+1 suffix lengths at length r. R > 0; normalizes
against avg_A ∑t just as P does. Chain author owns exact names and shares
them as soon as typed. Root owns matching actual probability law to P and R.

Sample type Ω = Fin (r+1) × V ×
  ((Fin r → D) × (Fin r → Fin ℓ) × (Fin r → Fin ℓ → V)).
Unused coordinates are padding. A path forces its selected layer entry
from the query side; sample either left or right side from the same raw
state and choices, preserving the exact chain correction identity.
Reference left uses raw layers. Reference right uses suffix after j+1
ignored layers when j<r, suffix of length zero when j=r. Uniform starting
head is a separate draw. Root can implement this recursively using
Fin.cases on j and the same Fin-tail on samples and outputs.

For rounding, endpoint refs refL,refR and query maps drawL,drawR act on Ω.
Each good draw is mapped injectively (independently per side and per
label) to raw copy × Fin M, possible when good fiber count ≤ M times
reference fiber count. Thus edge matchings on (Ω×Fin M) ⊕ (Ω×Fin M)
have ≥ |Ω|/2 edges of each color. The conclusion k≤8M log₂(2|Ω|M).
Use labels as linear maps from messages to ZMod 2, with pullback along a
sample map and sum in that module.
