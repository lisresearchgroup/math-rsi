#!/usr/bin/python3 -B
import argparse
import json
import math

Q = 5

def krawtchouk(n, a, i):
    total = 0
    for r in range(a + 1):
        if r <= i and a - r <= n - i:
            total += ((-1) ** r) * (Q - 1) ** (a - r) * math.comb(i, r) * math.comb(n - i, a - r)
    return total

def zero_cells(n, primal_bound):
    primal = {(0, 0), (n, n)}
    dual = {(0, 0), (1, 1), (1, 2), (2, 1), (1, 3), (3, 1), (2, 2)}
    for i in range(1, n + 1):
        primal.add((0, i)); primal.add((i, 0))
        dual.add((0, i)); dual.add((i, 0))
        for j in range(1, n + 1):
            if i + j <= primal_bound:
                primal.add((i, j))
    return primal, dual

def verify(path, primal_bound):
    with open(path, encoding='utf-8') as fh:
        cert = json.load(fh)
    n = cert['n']
    u = cert['u']; v = cert['v']; table = cert['t']
    if len(u) != n + 1 or len(v) != n + 1 or len(table) != n + 1:
        raise ValueError('certificate vector/table shape mismatch')
    if any(len(row) != n + 1 for row in table):
        raise ValueError('certificate table is not square')

    kernel = [[krawtchouk(n, a, i) for i in range(n + 1)] for a in range(n + 1)]
    primal = [[0] * (n + 1) for _ in range(n + 1)]
    dual = [[0] * (n + 1) for _ in range(n + 1)]
    for i in range(n + 1):
        for j in range(n + 1):
            primal[i][j] = u[i] + u[j] + sum(
                kernel[a][i] * table[a][b] * kernel[b][j]
                for a in range(n + 1) for b in range(n + 1)
            )
            dual[i][j] = v[i] + v[j] - (Q ** n) * table[i][j]
    weights = [math.comb(n, i) * (Q - 1) ** i for i in range(n + 1)]
    rhs = 2 * sum((u[i] + v[i]) * weights[i] for i in range(n + 1))
    gap = primal[0][0] + dual[0][0] - rhs
    pzero, dzero = zero_cells(n, primal_bound)
    pallowed = [(i, j) for i in range(n + 1) for j in range(n + 1) if (i, j) not in pzero]
    dallowed = [(i, j) for i in range(n + 1) for j in range(n + 1) if (i, j) not in dzero]
    pmin = min((primal[i][j], i, j) for i, j in pallowed)
    dmin = min((dual[i][j], i, j) for i, j in dallowed)
    pbad = [(i, j, primal[i][j]) for i, j in pallowed if primal[i][j] < 0]
    dbad = [(i, j, dual[i][j]) for i, j in dallowed if dual[i][j] < 0]
    print(f'certificate={path} n={n} primal_bound={primal_bound}')
    print(f'  zero_cells primal={len(pzero)} dual={len(dzero)}')
    print(f'  checked_cells primal={len(pallowed)} dual={len(dallowed)}')
    print(f'  minimum_coefficients primal={pmin[0]} at=({pmin[1]},{pmin[2]}) dual={dmin[0]} at=({dmin[1]},{dmin[2]})')
    print(f'  P00={primal[0][0]} Q00={dual[0][0]} rhs={rhs} gap=P00+Q00-rhs={gap}')
    if pbad:
        print(f'  RESULT=FAIL side=primal first=({pbad[0][0]},{pbad[0][1]},{pbad[0][2]}) negative_count={len(pbad)}')
        return 1
    if dbad:
        print(f'  RESULT=FAIL side=dual first=({dbad[0][0]},{dbad[0][1]},{dbad[0][2]}) negative_count={len(dbad)}')
        return 1
    if gap <= 0:
        print('  RESULT=FAIL reason=gap is not positive')
        return 1
    print('  RESULT=PASS')
    return 0

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('certificate')
    ap.add_argument('--primal-bound', type=int, default=7)
    args = ap.parse_args()
    raise SystemExit(verify(args.certificate, args.primal_bound))

if __name__ == '__main__':
    main()
