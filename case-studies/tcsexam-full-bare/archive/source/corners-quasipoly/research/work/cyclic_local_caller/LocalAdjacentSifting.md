# Local upper cuts on the two pairs incident to the small role

Work in a finite abelian group, in additive coordinates \(z=x+y\). Translate the ambient box to \(U\times V\), where \(U,V\) are regular Bohr sets, \(V\) is contained in a sufficiently small dilate of \(U\), and \(b=|U|\), \(v=|V|\). Let \(S,M\) be an exact positive optimum and its associated laws under the normalization of [Weighted Localization](../density/weighted-localization.md), on this box. Write \(s_X,s_Y,s_Z\) for their common marginal atom probabilities, extended by zero to the group. Set \(J=\theta^{-1}\log(1/F)\).

For each additive role, the optimum comparison for its singleton cut and Hölder give
\[
s_X(x)\le e^J/b,\qquad s_Y(y)\le e^J/v,\qquad s_Z(z)\le e^J/b.
\tag{1}
\]
Indeed the singleton fiber in the first and derived roles has size at most \(v\), and in the second role at most \(b\). For a positive common marginal atom \(s\) whose ambient fiber fraction is \(\lambda\), Hölder in the atomic tilt identity gives \(s^\theta\le \lambda^\theta/F\).

Fix \(0<\beta\le1/4\) and \(0<\eta<1\). The two raw proxies on the original product marginals are
\[
k_{XY}(x,y)=b s_Z(x+y),\qquad k_{YZ}(y,z)=b s_X(z-y).
\tag{2}
\]
If either raw proxy averages more than \(1+\beta\) on a cut of marginal product mass at least \(\eta\), there is a compatible child with \(F_{\rm child}/F\ge(1+c\beta)^\theta\). Its ambient region again has two large roles (one derived) and a small \(Y\) role. The new Bohr ranks exceed the previous union rank by \(O(\beta^{-2}(1+R+\log(1/\beta))^4)\), and logarithms of inverse minimum widths grow by \(O(1+R+\log(r+1)+\log(1/\beta))\), where
\[
R=O\left(\beta^{-1}(1+J+\log(1/\eta)+\log(1/\beta))^2\right).
\tag{3}
\]
Use \(r\ge1\) to bound the rank of the inherited Bohr lists. The large child has one rank/width update from the small old Bohr \(V\), and the small child is a further regular dilate by a polynomial factor at most \(c\beta/r_{\rm child}\) to maintain asymmetry. As usual, translates are allowed and weights outside the parent ambient box are set to zero.

## Relative local cross-sifting

Use the \(XY\) cut first. The normalized cut probabilities \(u\) on \(U\) and \(w\) on \(V\) satisfy \(b u\le M_X=e^J/\eta\) and \(v w\le M_Y=e^J/\eta\), respectively. Set \(M_Z=e^J\) and
\[
f(d)=b\sum_{x}u(x)s_Z(x+d).
\]
A cut violation gives \(E_w f>1+\beta\). For \(p\) an integer of order
\(\beta^{-1}(1+\log M_Y+\log(1/\beta))\) with sufficiently large constant, Hölder gives \(\|f\|_{L^p(\mu_V)}\ge1+\beta/2\).

Take a regular dilate \(V_0\) of \(V\) with factor \(\lambda_0\asymp\beta/r\) small enough that the thickening \(V^+=V_{1+\lambda_0}\) has size at most \((1+\beta/20)|V|\). Choose \(U^+\supset U-V_0\) of size at most \(2b\), possible from the assumed nesting. For \(t\in V_0,d\in V^+\) and an independent uniform \(p\)-tuple \(h\) in \(U^+\), let
\[
g_h(t)=\prod_{i=1}^p\frac{b\,u(h_i+t)}{M_X},
\qquad
j_h(d)=\prod_{i=1}^p\frac{b\,s_Z(h_i+d)}{M_Z};
\]
both weights lie in \([0,1]\). The key identity is
\[
\mathbb E_h g_h(t)j_h(d)
 =\left(\frac{b}{|U^+|M_XM_Z}\right)^p f(d-t)^p
 = \kappa^p f(d-t)^p .
\tag{4}
\]
To see it, expand a single factor and change variables \(x=h_i+t\). The first weight vanishes off \(U\), so the \(U^+\)-sampling range includes all terms on its support. For any \(t\in V_0\), the set \(V^+-t\) contains \(V\). Therefore the average of \(f(d-t)^p\) over the two small windows is at least
\((|V|/|V^+|)\|f\|_{L^p(\mu_V)}^p\).
For \(D=\{d:f(d)\ge1+\beta/4\}\), the fraction of this total coming from \(d-t\notin D\) is at most
\((|V^+|/|V|)[(1+\beta/4)/(1+\beta/2)]^p\le \beta/1000\).
Weight the tuples by the product of the two soft means \((E_{V_0}g_h)(E_{V^+}j_h)\). Dropping tuples of product mean below \(\kappa^p/4\) loses at most one quarter of the total. Thus one survivor gives independent soft laws \(T,W\) on \(V_0,V^+\) with \(\Pr(d-t\in D)\ge1-\beta/100\), each having relative pre-normalization mean at least \(\kappa^p/4\). Their relative log caps are at most \(O(p\log(2M_XM_Z))\le R\). The sampling region being the large window in (4) is what avoids paying the absolute Bohr density of \(V\) or the volume ratio \(|V|/|V_0|\).

## Smoothing for two nested soft inputs

Here \(T\) has density at most \(e^R\) relative to \(V_0\) and \(W\) density at most \(e^R\) relative to \(V^+\). The local bounded-test smoothing proof in [Local Roth](../next_cyclic/LocalRoth.md) applies to \(F_D=1_D*T\), testing against \(W\), with the following changes. Set \(q=O(1+R)\), \(\ell_0=O(1+R+\log(1/\beta))\), and use \(O(q\ell_0^2\beta^{-2})\) empirical samples from \(T\). Take a regular dilate \(E\) of \(V_0\) with factor \(c/(r\ell_0)\), up to a fixed factor, and measure \(L^q\) errors on a dilation \(V^{++}\) of \(V\) containing \(V^+ +4\ell_0 E\), of size at most \(2v\). This dilation has factor at most \(1+C\lambda_0\), so the volume bound follows by regularity and small \(c\). Choose the absolute sampling constant so the errors are \(O(\beta/\ell_0)\) with sufficiently small implied constant.

At least half the tuples are good under the product \(T\) law, by the pointwise empirical variance-tail calculation and Markov. Every tuple has atom mass at most \((e^R/|V_0|)^{\text{number of samples}}\), so there are at least \((e^{-R}|V_0|)^{\text{number of samples}}/2\) good tuples. Translating by \(E\) and averaging in \((V_0+E)^{\text{number of samples}}\) yields a set \(P\subseteq E\) of relative log inverse density \(O((1+R)q\ell_0^2\beta^{-2})\). Translation of good tuples transfers to the same translation of the tested functions via \(F_{\boldsymbol u+h}(x)=F_{\boldsymbol u}(x-h)\). Conditional Hölder against translates of \(W\), whose mass lies in \(V^{++}\) and whose relative \(L^{q'}\) norms there are bounded by an absolute constant, gives the same telescoping control for \(\nu=(\mu_P\circ\mu_P)^{*\ell_0}\) as in Local Roth, with total error at most \(c'\beta\).

Use relative spectrum extraction on \(P\subseteq E\) to find a regular Bohr set \(H\subseteq E\) where the spectrum at threshold \(1/2\) moves by at most \(\rho=c''\beta e^{-R/2}\). On its complement the multiplier \(\widehat \nu\) is at most \(2^{-2\ell_0}\). Cut the first \(L^2\) input to \(1_{V^{++}} F_D\), which changes neither tested convolution because its arguments are in that domain. Then \(\|1_{V^{++}} F_D\|_2\|dW/dU_G\|_2\le C e^{R/2}\); this is the matching-large-test-volume bound and uses neither the absolute density of \(V\) nor the volume ratio between \(V\) and \(V_0\). The Fourier error is \(O((\rho+2^{-2\ell_0})e^{R/2})\). Hence after choosing constants, \(\Pr(d-t+h\in D)\ge1-\beta/20\) for independent \(t,d,h\) from \(T,W,\mu_H\). The rank and width costs then follow from the relative spectrum lemma in Local Roth. Averaging \(f(d-t+h)\) gives a value at least \(1+c\beta\), so expanding \(f\) and fixing \(x,d,t\) shows a translate \(J_Z\) of \(H\) with \(b S_Z(J_Z)/|H|\ge1+c\beta\).

The \(YZ\) cut uses the same proof with large cut probability on the translate/support \(U+V\), marginal \(s_X\) on \(U\), and the small test law reflected from \(V\) to \(-V=V\). The sampling region \(U^+\) can then be the regular thickening containing \(U+V-V_0\), still of size at most \(2b\); the reflected translations do not alter the proof.

## Compatible potential gain

For either large selected role, keep it in the translate \(J_Z\) (or \(J_X\)) of \(H\), and cover the old \(Y\) window by all translates \(a+C\) of a much smaller regular dilate \(C\) of \(H\). For each \((x,y,z)\) in the fixed selected role window, \(y\in V\) lies in exactly \(|C|\) such windows, with \(a\in V-C\). If their reference and tilt masses are \(S_a,M_a\), then
\(\sum_a S_a=\sum_a M_a=|C| S_Z(J_Z)\) in the \(Z\) case. Jensen in \(\sum_a S_a^{1-\theta}\) shows there is a child with
\[
\frac{F_{\rm child}}{F}
 \ge \left(\frac{b\,v}{|V-C|\,|H|}S_Z(J_Z)\right)^\theta.
\]
This is the same overlap calculation as Weighted Localization, in the \((Z,Y)\) chart. In particular the denominator for the selected derived role is \(b\), independently of \(|U+V|/|U|\). Choose the dilate factor of \(C\) small enough that \(|V-C|/v\le1+(c/2)\beta\) by regularity and \(C\subseteq H_{c_0/r_{\rm child}}\). This gives the indicated gain and nesting. The \(X\) case uses the \((X,Y)\) chart.

The estimates prove acquisition of upper cuts for (2) by same-law compatible steps. They do not give a local product-factor repair or control the pair between the two large roles.

## Termination and physical widths

For the smaller positive caller schedule, fix \(a=1+\log(1/F_{\rm initial})\), \(\theta=c_0a^{-3}\), \(\beta=c_1a^{-1}\), and \(\log(1/\eta)=O(a^5)\). As long as \(F\) grows, all \(J\)'s stay \(O(a^4)\). Then \(R=O(a^{11})\), one-step rank increase is \(O(a^{46})\), and one-step logarithmic width growth is \(O(a^{11}+\log(r+1))\). Each violating cut increases \(\log F\) by at least \(c\theta\beta\). Since \(F\le1\), there are \(O(a^5)\) such steps. Starting from whole-group boxes, or from initial Bohr data of no larger order, the terminal rank is \(O(a^{51})\), and the terminal log inverse minimum width is \(O(a^{16})\). The elementary Bohr-density bound in Local Roth therefore puts both terminal window log inverse ambient densities at \(O(a^{67})\). Terminal spread here refers to (2) only.
