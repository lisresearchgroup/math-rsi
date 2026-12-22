# A single CRT component can buffer one Bohr phase

Write \(H=H_0\times\mathbb Z/q\), with \(\gcd(q,\exp H_0)=1\), and assume a character \(\chi\) is primitive on the second factor. In coordinates on that factor with \(\chi_B(b)=e^{2\pi i b/q}\), let \(\alpha(x)\in[0,1)\) represent the argument of \(\chi_{H_0}(x)\), divided by \(2\pi\). Set \(f(x)=\lfloor-q\alpha(x)\rfloor\bmod q\). Then every section
\[
 x\longmapsto(x,f(x)+b)
\]
has \(\chi\)-phase uniformly within \(1/q\) of \(b/q\). These \(|\mathbb Z/q|\) sections partition \(H\), and each is a graph over the whole \(H_0\). Moreover \(f(x)+f(y)-f(x+y)\bmod q\) lies in \(\{-1,0\}\), by ordinary floor addition and because \(\alpha(x)+\alpha(y)-\alpha(x+y)\) is an integer.

For a pair of such sections with parameters \(b,b'\), taking the preimage of an original corner-free input and selecting one of the two exact defect classes produces a corner-free model in \(H_0\). Indeed the external arm sums agree; the buffer arm sums then agree on the selected class by the defect formula. Since \(H_0\) coordinates are unchanged, a nonzero model step remains nonzero. Thus the incompatibility between one character window and exact subgroups can be traded for the removal of one CRT component and a binary layer selection.

This does not currently implement the local mixed density increment. A Bohr-band density boost from the sifter is much smaller than the factor-two cost of the exact defect selection. Choosing one representational graph per role before selecting the exact defect can pin different arm increments. I found no way to average over graph sections that removes this last mismatch for an arbitrary input.
