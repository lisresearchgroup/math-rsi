# Verification of MathRSI 217

The 11-page report states a global lower bound for real affine strict covers. Its mathematical proof and its partial Lean formalization have different scopes.

## Completed checks

- PDF compiled using pdfLaTeX and BibTeX without unresolved references or overfull boxes.
- The publication revision changes the requested author and affiliation lines and PDF author metadata. Pages 2–11 render identically to the preceding verified manuscript.
- The standard-library Python checker reproduces the exact rational sign checks, logarithm enclosures, all ten integer table rows and the percentage comparison.
- Lean 4.34.1 builds the complete supplied project. Its audit enumerates 147 public theorem declarations. No admitted proofs, native_decide or added axioms are used. The terminal theorem depends on propext, Classical.choice and Quot.sound.
- The Lean source hash manifest binds the archived sources to the supplied successful build.

The original build and audit logs are preserved in the Lean supplement. They were not regenerated for the author-line-only revision because its formal sources are unchanged.

## Exact boundary of the terminal theorem

Report217.powerBound takes a dimension n ≥ 3, a nonempty list of rational affine rows and HasTransfers n rows. At a cutoff A with b^A ≤ n < b^(A+1), HasTransfers supplies a nonnegative adjacent flow with the required source masses and local normalized edge witnesses. Lean derives the joint incoming bound, finite estimate and final natural-power inequality.

The transfer construction, consistent tie selection and matching of geometric choices to those witnesses are still proved in the manuscript. Passing from arbitrary real coefficients to rational coefficients while preserving all strict cuts and avoiding vertex zeros is also outside the current formalization. The code does not certify the additional extensions on pages 7–10.

Read lean/README.md inside the source archive for the complete mapping. The source code contains the explicit hypotheses. An axiom list does not list theorem parameters.

## Reproduction

Run python -B checks/verify_report.py from the extracted LaTeX source directory. Use Lean 4.34.1 and run bash check.sh from lean/. Check sha256sum -c verified/source-sha256.txt from that directory to compare the formal sources with the archived successful build.

The report's Python logarithm certificate uses 80 rational series terms. Lean includes an independent 15-term finite rational comparison and a terminal proof using exact integer powers. It does not require a formal real logarithm for the final power statement.

No external peer review or complete formal verification of the global real-hyperplane theorem is claimed.
