# Aggregate-carry model for cyclic prime groups

Let the ambient cyclic modulus \(N\) be prime. Choose pairwise coprime integers \(q_1,\ldots,q_r>1\), put \(Q=\prod_iq_i\), and assume \(rQ<N\). Write \(H=\prod_i\mathbb Z/q_i\mathbb Z\), with standard integer representatives. Define
\[
 \phi(x)=\sum_i q_i^{-1} x_i\pmod N,\qquad
 C(x,y)=\sum_i \left\lfloor (x_i+y_i)/q_i \right\rfloor .
\]
The map \(\phi\) is injective. Multiplying by \(Q\) gives the integer value \(\sum_i x_i Q/q_i\), which lies in \([0,rQ)\). Equality modulo \(N\) is integer equality, and its reductions modulo the pairwise coprime \(q_i\) recover each \(x_i\). The carry identity is
\[
 \phi(x)+\phi(y)=\phi(x+y\text{ in }H)+C(x,y)\pmod N .
\]

For any corner-free \(A\subseteq (\mathbb Z/N\mathbb Z)^2\), independent uniform translations \(u,v\) give the preimage set of pairs with \((u+\phi(x),v+\phi(y))\in A\) expected density \(\delta=|A|/N^2\). Pick translations realizing at least that average and retain the most populous of the \(r+1\) aggregate carry values. This gives a set of density at least \(\delta/(r+1)\) in \(H^2\). Two arms of a corner in this set have the same additive \(H\)-sum and the same aggregate carry, hence the same original cyclic sum. The first arm shares the original second coordinate with the base and the other shares the original first coordinate. The common cyclic increment is nonzero by injectivity. Thus the preimage carry layer is corner-free. This construction loses only \(\log(r+1)\) in the logarithmic density deficit.

Pairwise coprimality makes \(H\) cyclic of exponent \(Q\). The mixed fiber proof currently charges one factor of logarithmic exponent in its compatible annihilator losses, so this model alone does not reduce prime cyclic to that bounded-exponent regime.

## Repeated denominators and the detector issue

For non-coprime denominators the carry identity with all coefficients \(q_i^{-1}\) still holds. However, if \(m\) is their least common multiple, multiplication by \(m\) now puts the image among at most \(rm\) integer values, so it does not give a large injection or robust detector. In particular equal denominators yield only the one-dimensional sum-of-digits detector modulo the common denominator.

More generally choose coefficients \(t_i\) with \(q_i t_i=r_i\) modulo \(N\), replacing the carry color by \(\sum_i r_i\lfloor(x_i+y_i)/q_i\rfloor\), interpreted modulo \(N\). If the \(r_i\)'s lie inside a short integer interval, the carry color is cheap but the image \(\phi\) is also small after multiplication by \(m\). Independent coefficient seeds can augment the image, but a naive joint carry-color partition pays for each seed dimension and leaves the same circular detector-versus-density requirement. No low-cost higher-rank carrier is established here.
