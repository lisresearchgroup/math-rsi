# MathRSI 217 · Slicing every edge of the hypercube

**MathRSI Team**

MathRSI Research Program · [lisresearchgroup.github.io/math-rsi](https://lisresearchgroup.github.io/math-rsi/)

This directory accompanies the 11-page research report *An Improved Explicit Lower Bound for Slicing Every Edge of the Hypercube*. For strict covers of the n-dimensional Boolean cube by real affine hyperplanes, the manuscript proves

\[
s(n)\ge \left\lceil\frac{n}{11.41264\log_3 n-0.55}\right\rceil,\qquad n\ge3.
\]

The leading coefficient of n/ln n improves by approximately 75.24% over the explicit Wang–Zhang bound cited in the report. The asymptotic order remains n/ln n.

## Files

| File | Contents |
| --- | --- |
| [MathRSI-217.pdf](MathRSI-217.pdf) | Main result report, with proofs, four vector figures, comparisons and verification scope. |
| [MathRSI-217-LaTeX.zip](MathRSI-217-LaTeX.zip) | Editable LaTeX, TikZ sources, Python checkers, exact arithmetic outputs and Lean supplement. |
| [MathRSI-217-review.zip](MathRSI-217-review.zip) | Reproduction guide, arithmetic evidence, Lean build and axiom-audit logs, manuscript and editable sources. |
| [MathRSI-217-Lean.zip](MathRSI-217-Lean.zip) | Standalone Lean 4.34.1 project and its verified build transcript. |
| [VERIFICATION.md](VERIFICATION.md) | Scope, remaining formalization obligations and reproduction commands. |
| [SHA256SUMS](SHA256SUMS) | SHA-256 checksums of the four downloadable artifacts. |

The PDF, LaTeX archive and review archive follow the packaging used by [MathRSI 216](https://github.com/lisresearchgroup/math-rsi/tree/main/papers/mathrsi-216). No round-by-round research log is asserted by this package.

## Verification and limitations

The manuscript remains a research draft without external peer review. The Python checker reproduces the exact sign tests, logarithm enclosures and integer table. Lean compiles and audits 147 public theorem declarations, including the rational pointwise estimate, product distribution, energy estimate, finite summation and rounding.

The final Lean theorem has an explicit geometric transfer premise. It proves the natural-power statement

\[
3^{100000n+55000m}\le n^{1141264m}.
\]

Taking logarithms gives the numerical lower bound under the same premise. The current formalization does not construct the transfer and its local edge data from every strict cover, or formalize the reduction from real to rational coefficients. The extensions on report pages 7–10 are outside its Lean scope. The reported axiom audit has only Lean's standard dependencies. These facts do not amount to end-to-end formalization of the real-hyperplane theorem.

Codex assisted with derivation, implementation and drafting. Kimi Work reviewed intermediate arguments, exposition and figure designs. That review history is distinct from external peer review.

## Reproduce

Extract MathRSI-217-LaTeX.zip into a clean directory. With Python 3 run

~~~sh
python -B checks/verify_report.py
~~~

Compile main.tex with pdfLaTeX, then BibTeX and two further pdfLaTeX runs. The four figures are supplied as vector PDFs alongside their editable TikZ sources.

For Lean, use Lean 4.34.1 and its matching Lake, then run the following from the extracted source directory.

~~~sh
cd lean
bash check.sh
~~~

The supplement uses only bundled Lean libraries. Its README explains all hypotheses and maps the formal declarations to the report. Audit logs and source hashes are in lean/verified/. The standalone Lean archive has the same files without the surrounding manuscript.

[Return to the paper index](../README.md)
