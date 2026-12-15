# Explicit Constructions and Augmentations for the Degree–Diameter Problem

**SII Math RSI team** · Preprint revised 15 December 2026

[Read the paper](main.pdf) · [LaTeX source](main.tex) · [Later constructions](../followup/README.md)

The main text treats three ways of building large graphs under degree and distance constraints. It uses finite-field maps to control paths, redirects edges when copying neighborhoods in generalized quadrangles, and repairs paths after vertex insertions. Appendix D reports the 44 parameter pairs in the 17 November catalog. Appendix F adds twelve later examples with separate comparison dates.

For the earlier constructions see the [graph sources](../reproduce/README.md) and [diameter-five archive](../../../plugins/degree-diameter/archive/dd-latest-two-parameters-20261116/README.txt). The original catalog, verification notes and later results refer to different snapshots. A dated gain records a historical comparison.

## Build

From this directory run the following with TeX Live, BibTeX and latexmk.

```sh
latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
```

All figures use TikZ. The paper builds without downloading graphs or running a solver. The final page describes the joint writing and review by humans and AI systems.
