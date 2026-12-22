# Corner-free binary sets with nearly half-filled sum fibers

Let \(G=\mathbb F_2^d\), \(n=|G|\), and let \(A\) be corner-free. For a palette \(C\subseteq G\) of \(M>0\) colors put \(p_s=|\{x:(x,s+x)\in A\}|/n\), \(B=\sum_{s\in C}(1/2-p_s)\), and \(L=1+\lceil\log_2(n/M)\rceil\). If \(B\le M/(128L)\), then \(M<64L\). If \(C\) is the full occupied palette, this gives a linear logarithmic threshold on the density. The fibers may be arbitrary.

For distinct \(s,t\), the two fibers have at most two occupancies on the pair \(\{x,x+s+t\}\). Three occupancies would give two points of one color and a crossed base in the other. For \(g_s=1_{X_s}-1/2\), \(b_s=1/2-p_s\), and \(h=s+t\), the function \(\Pi_h(g_s+g_t)=(g_s+g_t+\tau_hg_s+\tau_hg_t)/2\) is in \([-1,0]\). Its squared norm is at most \(b_s+b_t\) since \(v^2\le-v\) there. In particular \(b_s+b_t\ge0\).

For a binary character \(\chi\) and \(\sigma=\pm1\), write \(C_\sigma=\{s\in C:\chi(s)=\sigma\}\). Parseval on \(\Pi_h\) and sum over pairs give
\[
 \sum_\chi\sum_{\sigma=\pm1}\sum_{\{s,t\}\subset C_\sigma}
      (\widehat g_s(\chi)+\widehat g_t(\chi))^2\le(M-1)B .
\]
For \(m\ge2\) real numbers \(v_i\), the pair sum of \((v_i+v_j)^2\) equals \((m-2)\sum_i v_i^2+(\sum_i v_i)^2\). When \(m=1\), it is zero. Since \(\|g_s\|_2^2=1/4\), some nonempty character side has size at most \(2+4(M-1)B/M\le2+4B\). Indeed if all nonempty sides are larger, the pair identity bounds the displayed left side below by strictly more than \((M-1)B\). When \(2+4B<M/2\), the resulting character is nontrivial, and its other side contains all but at most \(2+4B\) palette colors.

Retain the majority color coset of the kernel \(H\) of this character. The total deficit on its \(M'\) colors is at most \(B+B/(M-2)\) for \(M\ge3\). In fact at most one \(b_s\) is negative, and if its magnitude is \(c\), all other deficits are at least \(c\), so \(B\ge(M-2)c\). Choose the better first-coordinate coset of \(H\) in average deficit for this retained palette. The color deficits recomputed relative to \(|H|\) on that coset have total at most the old majority deficit, by averaging the two cosets. The corresponding second-coordinate coset follows from the sum-coset condition. Translate the slice and palette to \(H\). The set remains corner-free. Keep the palette labels of any resulting empty fibers, since the pair inequality also permits empty fibers.

Suppose initially \(M_0\ge64L\) and \(B_0\le M_0/(128L)\). Iterate the step up to \(2L\) times. As long as \(M_j\ge M_0/2\), multiplying the per-step deficit factor \(1+1/(M_j-2)\) for at most \(2L\) steps gives \(B_j\le2B_0\), since \(M_j-2\ge M_0/4\). Each step drops at most \(8B_0+2\) colors, so the total drop is at most \(M_0/8+4L<M_0/2\). These are inductive bounds, and \(2+4B_j<M_j/2\) holds at every step. If the ambient dimension runs out early, the palette size already exceeds the ambient order. After \(2L\) steps the ambient order is \(n/2^{2L}<M_0/2\), also a contradiction. Hence \(M_0<64L\).

At exact half occupancy one can instead get \(M\le2(d+1)\) directly. For every \(s\) there is a nonzero character with \(\widehat g_s(\chi)\ne0\). If its side through \(s\) had at least three colors, the pair equations would force all its coefficients to vanish. Thus the indicator of that affine hyperplane, restricted to \(C\), is a binary affine-linear row supported on at most two colors and taking value one at \(s\). A basis of such rows must cover all \(M\) colors by their union of supports, yet their span has dimension at most \(d+1\).

The dyadic step is a compatible density gain on the palette without any initial affine-fiber requirement. Its input remains average fiber occupancy within inverse-logarithmic error of half. There is no argument producing that occupancy at the right scale for an arbitrary sparse \(A\).
