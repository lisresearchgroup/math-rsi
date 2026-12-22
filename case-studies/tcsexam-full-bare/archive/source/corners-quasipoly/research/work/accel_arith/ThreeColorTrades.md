# Balanced exchanges along color lines in characteristic three

Let \(G=\mathbb F_3^r\), \(n=3^r\), and \(X_s=\{x:(x,s-x)\in A\}\) for \(A\subseteq G^2\). Put \(\varepsilon=1/4096\). If \(|A|>5n^2\exp(-\varepsilon^2r/2)\), there are three distinct colors \(s,s+d,s-d\) with \(d\in X_w-X_w\) for each of the three colors \(w\). For corner-free \(A\) these six inputs can be exchanged for six hole occurrences while preserving all three coordinate multisets. Repetition gives disjoint inputs covering all but at most \(5n^2\exp(-\varepsilon^2r/2)\) points.

## Color lines from a decorated progression tensor

Take \(D=\lfloor(1+\varepsilon)r\rfloor\). Polynomial functions on \(G\) have the monomial basis with each exponent in \(\{0,1,2\}\). The number \(t\) of these monomials with degree above \(D\) satisfies \(t\le ne^{-\varepsilon^2r/2}\), by applying Hoeffding to the sum of \(r\) independent uniform exponents in \(\{0,1,2\}\). This is the exponential moment bound \(\mathbb E e^{\lambda(J_i-1)}\le e^{\lambda^2/2}\) for each exponent. Its left side is \((1+2\cosh\lambda)/3\le\cosh\lambda\le e^{\lambda^2/2}\).

For every heavy color \(w\) with \(|X_w|>2t\), the argument in [TwoColorTrades.md](TwoColorTrades.md) supplies degree-\(D\) polynomials \(f_w,g_w\) supported on \(X_w\) with nonzero dot product. Rescale one polynomial so that \(C_w(0)=1\), where
\[
C_w(h)=\sum_{x\in G} f_w(x)g_w(x+h)\quad\text{in }\mathbb F_3.
\]
This correlation vanishes off \(X_w-X_w\). In the monomial expansion before summing over \(x\), any surviving term uses degree at least 2 in each \(x_i\), since \(\sum_{a\in\mathbb F_3}1=\sum_{a\in\mathbb F_3}a=0\). Thus \(C_w\) is a polynomial of degree at most \(2D-2r\le2\varepsilon r\). Reduce each exponent to at most 2. If \(R\) is the number of monomials in this degree range, then
\[
R\le (1+1/256+1/65536)^r256^{2\varepsilon r}\le e^{r/120}.
\]
The first inequality uses the generating function for exponents with parameter \(1/256\). For the second, the logarithm per coordinate is at most \(1/256+1/65536+16\log(2)/4096<1/120\).

On three copies of the heavy-color set, take the tensor
\[
\mathbf 1_{s_1+s_2+s_3=0}\,C_{s_1}(s_2-s_1)C_{s_2}(s_3-s_2)C_{s_3}(s_1-s_3).
\]
The first factor has slice rank at most \(3n e^{-r/18}\). Its polynomial representation is the product, over coordinates, of \(1-(s_{1i}+s_{2i}+s_{3i})^2\). Every monomial has one mode of degree at most \(2r/3\), with at most \(ne^{-r/18}\) possible monomials in that mode by the same binomial-moment argument. If a polynomial with degree at most \(2\varepsilon r\) in one variable block has coefficients depending arbitrarily on one other block, it is a sum of at most \(R\) products of single-mode functions. This applies to each correlation factor after viewing it as a polynomial in the other color. Multiplying a slice by a product of single-mode functions is still a slice, so the entire tensor has slice rank at most \(3n e^{-r/18}R^3\le3n e^{-r/36}\).

In characteristic three a triple with zero sum is either constant or a three-point line, and in the latter case all three cyclic differences equal the same nonzero \(d\). In the absence of the stated line on which all three fibers contain \(d\) as a difference, the weighted tensor is diagonal with every diagonal entry equal to 1. Its slice rank is the number of heavy colors by the diagonal slice-rank bound. Add at most \(2tn\) points in the light colors and at most \(3n^2e^{-r/36}\) in the heavy colors to obtain the threshold. [Diagonal slice-rank proof](../resume_arithmetic/DIAGONAL_HOLES.md)

## Balanced exchange

Two points \((x,y),(x+d,y-d)\) of color \(w\) can be replaced by \((x+d,y),(x,y-d)\) of colors \(w+d,w-d\). The first and second coordinate multisets stay the same, and if the inputs are in corner-free \(A\), the outputs are outside \(A\). For the first output, a step \(-d\) reaches both inputs, and for the second a step \(d\) does. The geometry is Lean checked in ColorTrades.lean (`ColorTrades.lean`).

With one such pair in each of \(s,s+d,s-d\), swapping all three pairs removes two occurrences of each of these colors and inserts two occurrences of each. The six inputs are distinct because each pair is in a distinct color and \(d\ne0\). Outputs are counted with multiplicity. Apply the line bound to the remaining input set at each stage, and apply corner-freeness to the original set to ensure every output is a hole. The same reasoning applies inside product cells of a common subgroup after translation.

The argument for a tensor enforcing a full line of \(p\) colors would impose \(p-2\) independent equations, and its degree cutoff is favorable for \(p<4\). Repeated outputs remain possible in characteristic three. Controlling their entropy cost and deriving a density bound remain open.
