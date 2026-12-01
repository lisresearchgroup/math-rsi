#!/usr/bin/env python3
"""Replay of the dimension-twelve integer certificate (Proposition C of PROOF.md).

Python standard library only, exact integer arithmetic, no optimisation, no rounding.

Inputs (defaults are the files shipped next to this script):
  cert_n12_six.json                       fields n, u, v, t
  formal/Twelve/OrdinarySix.lean      the same literals as used by the Lean proof

What is checked, with n = 12, mu_i = C(n,i) 4^i, K[a][i] = [z^a] (1+4z)^(n-i) (1-z)^i:
  P[i][j] = u[i] + u[j] + (K^T t K)[i][j]
  Q[i][j] = v[i] + v[j] - 5^n t[i][j]
  R       = 2 * sum_i (u[i] + v[i]) mu_i
  (S1) P[i][j] >= 0 unless (i,j) is in E_W = {(0,0), (n,n)} + {i>=1, j>=1, i+j<=6}
  (S2) Q[i][j] >= 0 unless (i,j) is in E_V = {(0,0), (1,1), (1,2), (2,1)}
  (S3) P[0][0] + Q[0][0] - R > 0
The exempt sets are generated here from these rules; they are not read from the certificate.
Exit status 0 means every check passed.
"""
import hashlib
import json
import re
import sys
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
N = 12


def krawtchouk(n):
    """K[a][i] = coefficient of z^a in (1+4z)^(n-i) (1-z)^i, by polynomial multiplication."""
    table = [[0] * (n + 1) for _ in range(n + 1)]
    for i in range(n + 1):
        poly = [1]
        for factor in [[1, 4]] * (n - i) + [[1, -1]] * i:
            nxt = [0] * (len(poly) + 1)
            for a, c in enumerate(poly):
                nxt[a] += c * factor[0]
                nxt[a + 1] += c * factor[1]
            poly = nxt
        for a in range(n + 1):
            table[a][i] = poly[a]
    return table


def lean_literals(path):
    """Read u, v, t and the kernel table from the Lean source."""
    src = Path(path).read_text()
    ints = lambda text: [int(x) for x in re.findall(r"-?\d+", text)]
    u = ints(re.search(r"\n  u := !\[(.*?)\]\n", src).group(1))
    v = ints(re.search(r"\n  v := !\[(.*?)\]\n", src).group(1))
    t = [ints(row) for row in re.search(r"\n  t := !!\[(.*?)\]\n", src, re.S).group(1).split(";")]
    k = [ints(row) for row in
         re.search(r"kernel12six : WeightTable 12 :=\n  !!\[(.*?)\]\n", src, re.S).group(1).split(";")]
    return u, v, t, k


def replay(n, u, v, t):
    idx = range(n + 1)
    assert len(u) == len(v) == len(t) == n + 1 and all(len(row) == n + 1 for row in t)
    assert all(type(x) is int for x in u + v) and all(type(x) is int for row in t for x in row)
    k = krawtchouk(n)
    mu = [comb(n, i) * 4 ** i for i in idx]
    tk = [[sum(t[a][b] * k[b][j] for b in idx) for j in idx] for a in idx]
    p = [[u[i] + u[j] + sum(k[a][i] * tk[a][j] for a in idx) for j in idx] for i in idx]
    q = [[v[i] + v[j] - 5 ** n * t[i][j] for j in idx] for i in idx]
    r = 2 * sum((u[i] + v[i]) * mu[i] for i in idx)
    exempt_w = {(0, 0), (n, n)} | {(i, j) for i in range(1, n + 1) for j in range(1, n + 1) if i + j <= 6}
    exempt_v = {(0, 0), (1, 1), (1, 2), (2, 1)}
    cells_w = [(i, j) for i in idx for j in idx if (i, j) not in exempt_w]
    cells_v = [(i, j) for i in idx for j in idx if (i, j) not in exempt_v]
    bad_w = [(i, j, p[i][j]) for i, j in cells_w if p[i][j] < 0]
    bad_v = [(i, j, q[i][j]) for i, j in cells_v if q[i][j] < 0]
    gap = p[0][0] + q[0][0] - r
    print(f"n={n}")
    print(f"primal cells checked: {len(cells_w)}, least coefficient {min(p[i][j] for i, j in cells_w)}")
    print(f"dual cells checked:   {len(cells_v)}, least coefficient {min(q[i][j] for i, j in cells_v)}")
    print(f"primal exempt (i<=j): {sorted(c for c in exempt_w if c[0] <= c[1])}")
    print(f"dual exempt (i<=j):   {sorted(c for c in exempt_v if c[0] <= c[1])}")
    print(f"P00={p[0][0]} Q00={q[0][0]} R={r}")
    print(f"P00+Q00-R={gap}")
    if bad_w:
        print("FAIL (S1): first negative primal coefficient", bad_w[0])
    if bad_v:
        print("FAIL (S2): first negative dual coefficient", bad_v[0])
    if gap <= 0:
        print("FAIL (S3): corner gap is not positive")
    return not bad_w and not bad_v and gap > 0, k


def main(argv):
    cert_path = Path(argv[1]) if len(argv) > 1 else HERE / "cert_n12_six.json"
    lean_path = Path(argv[2]) if len(argv) > 2 else HERE / "formal" / "Twelve" / "OrdinarySix.lean"
    raw = cert_path.read_bytes()
    cert = json.loads(raw)
    print(f"certificate {cert_path.name} sha256 {hashlib.sha256(raw).hexdigest()}")
    if cert["n"] != N:
        print(f"FAIL: certificate dimension {cert['n']} is not {N}")
        return 1
    u, v, t = cert["u"], cert["v"], cert["t"]
    if any(t[i][j] != t[j][i] for i in range(N + 1) for j in range(N + 1)):
        print("FAIL: t is not symmetric")
        return 1
    ok, k = replay(N, u, v, t)
    lu, lv, lt, lk = lean_literals(lean_path)
    same = (lu, lv, lt) == (u, v, t)
    print(f"Lean literals u, v, t equal to the certificate: {same}")
    print(f"Lean kernel table equal to the Krawtchouk formula: {lk == k}")
    ok = ok and same and lk == k
    print("PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
