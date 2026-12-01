"""Stdlib-only exact verifier: ordinary symmetric split-weight Farkas certificate (u, v, t), base rules + optional
additional zero cells (the paper proves the weight-seven cells). usage: python3 -B replay_ord_x.py cert.json [--extra-dual 2,3] [--extra-primal 1,6 ...]
Zero cells are generated HERE from the rules and the flags (never read from the certificate).
primal exempt: (0,0), (n,n), i>=1&j>=1&i+j<=6, axis cells, plus --extra-primal cells (mirrored)
dual   exempt: (0,0), (1,1),(1,2),(2,1),(1,3),(3,1),(2,2), axis cells, plus --extra-dual cells (symmetrised)
PASS iff P>=0 off E_W, Q>=0 off E_V, P00+Q00-R>0 (P_ij=u_i+u_j+(K^T T K)_ij, Q_ij=v_i+v_j-5^n T_ij, R=2 sum (u_i+v_i) mu_i)."""
import json, sys
from math import comb

def kraw(n, a, i):
    return sum((-1) ** t * 4 ** (a - t) * comb(i, t) * comb(n - i, a - t) for t in range(max(0, a + i - n), min(i, a) + 1))

def rules(n, extra, extra_primal=()):
    N = range(n + 1)
    EW = {(0, 0), (n, n)}
    EW |= {(i, j) for i in N for j in N if i >= 1 and j >= 1 and i + j <= 6}
    EW |= {(i, j) for i in N for j in N if (i == 0) != (j == 0)}
    for (i, j) in extra_primal:
        EW |= {(i, j), (j, i)}
    EV = {(0, 0), (1, 1), (1, 2), (2, 1), (1, 3), (3, 1), (2, 2)}
    EV |= {(i, j) for i in N for j in N if (i == 0) != (j == 0)}
    for (i, j) in extra:
        EV |= {(i, j), (j, i)}
    return EW, EV

def verify(c, extra, extra_primal=()):
    n = c["n"]; N = range(n + 1); u, v, t = c["u"], c["v"], c["t"]
    if not (len(u) == len(v) == len(t) == n + 1 and all(len(r) == n + 1 for r in t)):
        return False, "shape mismatch"
    if not all(type(x) is int for x in u + v + [y for r in t for y in r]):
        return False, "non-integer entry"
    if any(t[i][j] != t[j][i] for i in N for j in N):
        return False, "T not symmetric"
    K = [[kraw(n, a, i) for i in N] for a in N]
    mu = [comb(n, i) * 4 ** i for i in N]
    TK = [[sum(t[a][b] * K[b][j] for b in N) for j in N] for a in N]
    P = [[u[i] + u[j] + sum(K[a][i] * TK[a][j] for a in N) for j in N] for i in N]
    Q = [[v[i] + v[j] - 5 ** n * t[i][j] for j in N] for i in N]
    R = 2 * sum((u[i] + v[i]) * mu[i] for i in N)
    EW, EV = rules(n, extra, extra_primal)
    print(f"n={n} extra_dual_zero(flag)={sorted(extra)} extra_primal_zero(flag)={sorted(extra_primal)}")
    print(f"  primal exempt ordered cells={len(EW)} upper={sorted(x for x in EW if x[0]<=x[1] and x[0]>0 and x[1]>0)} + axes + (0,0)")
    print(f"  dual   exempt ordered cells={len(EV)} upper={sorted(x for x in EV if x[0]<=x[1] and x[0]>0 and x[1]>0)} + axes + (0,0)")
    cw = cv = 0; minP = minQ = None
    for i in N:
        for j in N:
            if (i, j) not in EW:
                cw += 1; minP = P[i][j] if minP is None else min(minP, P[i][j])
                if P[i][j] < 0: return False, f"primal P[{i}][{j}] = {P[i][j]} < 0"
            if (i, j) not in EV:
                cv += 1; minQ = Q[i][j] if minQ is None else min(minQ, Q[i][j])
                if Q[i][j] < 0: return False, f"dual Q[{i}][{j}] = {Q[i][j]} < 0"
    gap = P[0][0] + Q[0][0] - R
    print(f"  checked cells: primal={cw} dual={cv}  min P={minP} min Q={minQ}\n  P00={P[0][0]} Q00={Q[0][0]} R={R}\n  gap=P00+Q00-R={gap}")
    if gap <= 0: return False, f"gap {gap} <= 0"
    return True, ""

if __name__ == "__main__":
    a = sys.argv[1:]; extra = []; extrap = []; files = []
    while a:
        x = a.pop(0)
        if x == "--extra-dual": extra.append(tuple(int(s) for s in a.pop(0).split(",")))
        elif x == "--extra-primal": extrap.append(tuple(int(s) for s in a.pop(0).split(",")))
        else: files.append(x)
    rc = 0
    for f in files:
        ok, msg = verify(json.load(open(f)), extra, extrap)
        print(f"  {f}: RESULT:", "PASS" if ok else "FAIL: " + msg)
        rc |= (not ok)
    sys.exit(rc)
