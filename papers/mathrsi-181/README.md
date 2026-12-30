# MathRSI 181 — Realization of sign-gyration classes

**MathRSI Team**  
MathRSI Research Program · [lisresearchgroup.github.io/math-rsi](https://lisresearchgroup.github.io/math-rsi)

For each primitive nonnegative integral matrix A with spectral radius greater than one, every class in the missing-period obstruction group is realized by an order isomorphism from its ordered dimension module to that of a primitive target B with the same polynomial det(I − tA). This addresses Open Problem 4.3 of *Conjugacy of Shifts of Finite Type Is Decidable*.

| Artifact | Contents |
| --- | --- |
| [MathRSI-181-R7.pdf](MathRSI-181-R7.pdf) | Eight-page main result report, with the Lean proof described in Appendix A. |
| [MathRSI-181-LaTeX.zip](MathRSI-181-LaTeX.zip) | Report source, bibliography and vector figure. |
| [MathRSI-181-review.zip](MathRSI-181-review.zip) | Report, sources, Lean project, finite checks and verification logs. |
| [MathRSI-181-Lean.zip](MathRSI-181-Lean.zip) | Standalone Lean project and reproduction guide. |
| [INVENTORY.json](INVENTORY.json) | Artifact sizes and SHA-256 digests. |

The artifact layout follows [MathRSI 216](../mathrsi-216/). The review package contains the checked proof and its evidence. It does not contain a transcript of the earlier model discussions.

## Reproduction

Extract the review package into an empty directory. For the report, run pdfLaTeX, BibTeX and two further pdfLaTeX passes on `main.tex`. For the formal proof, run

```bash
bash lean/check.sh
```

The Lean project requires Lean 4.34.1, Lake, Git, Bash, Python 3 and GNU coreutils on Linux or WSL. Initial dependency and Mathlib cache installation needs network access. The pinned dependencies are recorded in `lean/lake-manifest.json`. See `lean/README.md` for the offline option and proof structure.

The declaration `ShiftConjugacy.Realization181.main` proves the realization statement with the spectral-radius hypothesis. It uses the original definitions of `ModuleIso`, `IsOrderIso`, `Ob` and `invariants`. The additional declaration `by_steps` expresses the invariant using the original `HasInvariant` relation.

The recorded verification recompiled all ten added modules after checking the hashes of 198 upstream modules compiled in the same session. All 208 source files have recorded SHA-256 digests. LeanChecker successfully replayed the ten extension modules. The three final declarations depend only on `propext`, `Classical.choice` and `Quot.sound`.

The report's conjugacy-class quotient corollary has a mathematical proof in the report. The end-to-end formalization in this package covers the realization theorem. The optional companion walk bound has a separate standard-library proof under `bounds/`.

## Provenance

The upstream Lean files come from [note 181 and its shared library](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000181-shift-conjugacy-decidable/lean), pinned to commit `a9d52cd52f439085d5bcb306a8c318cd258878e9`. They retain their original MIT license in `lean/LICENSE-MIT`. The source hashes and original Git blob IDs are included in the packages.
