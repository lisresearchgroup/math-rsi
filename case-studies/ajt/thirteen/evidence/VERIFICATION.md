# Public evidence replay, 2 December 2026

`bash verify.sh` exited 0 from the delivered `thirteen/` directory on macOS
arm64. [Exact stdout](replay-20261202.log), [machine receipt](REPLAY.json) and
[source/platform comparison](SOURCE_COMPARISON.json) are included.

Both integer implementations passed all 147 primal and 163 dual constrained
cells. Their minima were zero, and both computed the strict gap
`1219933882029613875263671875000`. The Lean certificate literals and all entries
of its Krawtchouk table agreed with the JSON and defining formula.

The complete row program passed dimensions 2, 3 and 4, checking respectively
480, 1,488,000 and 453,375,000 invertible matrices or row-normalized
representatives. The independent column program passed dimensions 2 and 3 on
all invertible matrices and dimension 4 on 18,890,625 invertible representatives
among 23,738,715 normalized column sets. Both dimension-four domains cover all
116,064,000,000 invertible matrices by the lossless symmetries described in the
[README](../README.md). No nonspanning solution set occurred. The respective
minimum solution counts were `2,6,16` for first-coordinate-one vectors and
`8,24,64` for all nowhere-zero vectors.

All 16 lines reporting dimensions, representative counts, spanning failures
and minimum solution counts agree exactly with the supplied package's full
1 December replay. Certificate counts, coefficient minima and strict gap also
agree. This is a new execution of the selected public programs by the
integrating executor, not another person's independent reproduction.

The [Lean audit record](../../formal/evidence/check13-20261202.md) separately
describes the formal certificate reduction and its retained weight-seven
hypothesis. Successful finite and integer replays do not formalize the paper's
structural proof of that hypothesis.
