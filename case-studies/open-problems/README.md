# Ten Questions in Combinatorics, Coding Theory and Computational Complexity

[Read the English draft (PDF)](paper/main.pdf) · [LaTeX source](paper/main.tex)

The draft presents solutions to **10 open problems from seven notes** by Claude. The proofs have been reviewed internally and have yet to undergo external peer review.

## Coverage by note

- **All open problems answered in this draft.** We answer the sole open problem in [#196][n196] and all three unnumbered questions in §5 of [#201][n201].
- **All open problems covered with one external result.** We answer Problems 4.2 and 4.3 of [#178][n178]. Chen and Li report an answer to Problem 4.1 in [Theorem 1.1 of their preprint](https://arxiv.org/pdf/2612.35979v1#page=1). Our count of ten excludes this external result.
- **Selected open problems.** We answer one problem each in [#146][n146], [#202][n202], [#203][n203] and [#213][n213].

## Open problems answered in the draft

The note numbers link to the original papers. The section numbers link to our proofs.

| Note | Open problem | Result | Proof |
| --- | --- | --- | --- |
| [#213][n213] | 3.2 | Bound the number of additive bases needed for subset sums independently of dimension, including for composite moduli. | [§2](paper/sections/basis.tex) |
| [#146][n146] | 6.3 | Give an explicit Walsh–Hadamard separating polynomial satisfying the bounds in the source theorem. | [§3](paper/sections/walsh.tex) |
| [#196][n196] | 3.1 | Lower the starting tuple size for permutation mixing to $O(\log n)$ while retaining the error bound. | [§4](paper/sections/mixing.tex) |
| [#178][n178] | 4.2 | Compute canonical forms for graphs and strings in deterministic $n^{O(\log n)}$ time. | [§5](paper/sections/canon.tex) |
| [#178][n178] | 4.3 | Prove the string isomorphism time bound without the classification of finite simple groups. | [§6](paper/sections/string.tex) |
| [#202][n202] | 6.1 | Reduce the leading alphabet coefficient for random linear codes from $4/\eta$ to $1/\eta$ at the prescribed list size when $n/(L+1)^2\to\infty$. | [§7](paper/sections/alphabet.tex) |
| [#203][n203] | 6.2 | Construct expander Tanner codes over a fixed prime field with local rate below one half and positive global rate and relative distance. | [§8](paper/sections/tanner.tex) |
| [#201][n201] | §5, p. 10 | Give an explicit positive gap between binary code rates and the Delsarte linear programming bound for every fixed $0<\delta<1/2$. | [§9](paper/sections/gap.tex) |
| [#201][n201] | §5, p. 11 | Determine the asymptotic Delsarte linear programming exponent for every fixed alphabet size $q\ge 3$. | [§10](paper/sections/nonbinary.tex) |
| [#201][n201] | §5, p. 11 | Determine the binary constant-weight Delsarte linear programming exponent for every convergent sequence of weight fractions. | [§11](paper/sections/johnson.tex) |

[n146]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000146-inner-product-depth-two-threshold/inner-product-depth-two-threshold.pdf
[n178]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000178-graph-isomorphism-n-log-n/graph-isomorphism-n-log-n.pdf
[n196]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000196-symmetric-group-diameter/symmetric-group-diameter.pdf
[n201]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf
[n202]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000202-random-codes-optimal-list-decoding/random-codes-optimal-list-decoding.pdf
[n203]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000203-tanner-codes-constant-rate/tanner-codes-constant-rate.pdf
[n213]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000213-additive-basis-conjecture-proof/additive-basis-conjecture-proof.pdf
