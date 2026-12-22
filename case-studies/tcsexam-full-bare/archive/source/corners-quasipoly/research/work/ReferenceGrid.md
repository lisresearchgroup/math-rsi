# Upper grid control under a strong support hypothesis

Let X,Z,Y be nonempty sets in a finite additive group, b=|Y|/|G|, and g(x,z)=1_Y(z−x). Fix p≥1, 0<ε≤1 and η≤ε b^(2p)/10. Suppose every rectangle U×V⊂X×Z with both relative side measures ≥η satisfies E_{U,V}g≤(1+ε)b.

For x∈X put B_x={z∈Z:g(x,z)=1}. Fewer than η of rows can have |B_x|/|Z|>(1+ε)b, or their product with all Z violates the rectangle hypothesis. For a remaining row x, set K(x,x')=E_z g(x,z)g(x',z). If |B_x|/|Z|<η then K<η. Otherwise fewer than η of rows x' have E_{z∈B_x}g(x',z)>(1+ε)b. On all other pairs K≤(1+ε)^2 b². Hence
`E_{x,x'} K(x,x')^p ≤ ((1+ε)^2 b²)^p + 2η`.
The normalized p-norm of K/b² is at most (1+ε)²+ε/5.

The cross-sifting implication in density/one-dimensional-increment.md says failure of the rectangle hypothesis yields a Bohr increment in Y, with log index polynomial in ε⁻¹ and the logarithms of inverse ambient densities of Y,U,V. If each mask has log inverse density ≤L and p is polynomial in L, this cost is poly(L,ε⁻¹). This upper-grid bound covers spikes that survive weaker uncut-autocorrelation and degree hypotheses.

The mask Y must be exactly the one used in the arithmetic count. A compatible localization step is needed when its strong rectangle bound fails. This estimate leaves untouched the loss of absolute projection density in graph cuts and supplies no signed lower comparison by itself.
