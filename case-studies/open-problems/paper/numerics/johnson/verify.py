"""Interval bounds for the constant-weight Delsarte limit. See the paper for the proof."""

from flint import acb, arb, arb_mat, ctx


ctx.prec = 192
N, K, M = 48, 90, 144
A = arb("1.56559496993138032988360690644")
a = arb("0.1639705736934295799409161884")
c, d = (1 + a) / 2, (1 - a) / 2
eta = arb("1e-21")
rho = arb("1.3")
delta = arb(3) / 8
log2 = arb(2).log()
capital_lambda = 3 * arb(3).log() - 2 * log2


def inverse_joukowski(r):
    """lambda for a point whose reciprocal normalized coordinate is r."""
    return r / (1 + (1 - r * r).sqrt())


def solve_density():
    theta = [arb(2 * j + 1) / (2 * M) for j in range(M)]  # in units of pi
    x = [t.cos_pi() for t in theta]
    # The constant terms make f(1) and g(-1) exactly zero.
    cf = arb_mat([[(2 * k * t).cos_pi() - 1 for k in range(1, N + 1)]
                  for t in theta])
    cg = arb_mat([[(k * t).cos_pi() - (-1) ** k for k in range(1, K + 1)]
                  for t in theta])

    li = inverse_joukowski(acb(0, -A)) ** 2
    l0 = inverse_joukowski(-d / c)
    p = [inverse_joukowski(acb(0, -A * (a + 2 * d * t))) ** 2 for t in x]
    q = [inverse_joukowski(2 * d * A * t / acb(-a * A * t, 1)) for t in x]
    df = arb_mat([[(v ** k).real * 2 / M for v in p]
                  for k in range(1, N + 1)]) * cg
    dg = arb_mat([[(v ** k).real * 2 / M for v in q]
                  for k in range(1, K + 1)]) * cf

    # Use the total mass equation in place of the first g equation.
    rows = [[int(i == j) for j in range(N)] + [df[i, j] for j in range(K)]
            for i in range(N)]
    rows += [[-1] * N + [-(-1) ** k for k in range(1, K + 1)]]
    rows += [[dg[i, j] for j in range(N)] + [int(i == j) for j in range(K)]
             for i in range(1, K)]
    rhs = [[(li ** k).real * 2] for k in range(1, N + 1)]
    rhs += [[1]] + [[-l0 ** k] for k in range(2, K + 1)]
    solution = arb_mat(rows).solve(arb_mat(rhs))
    f = [solution[k, 0] for k in range(N)]
    g = [solution[N + k, 0] for k in range(K)]
    f.insert(0, -sum(f))
    g.insert(0, -sum((-1) ** (k + 1) * v for k, v in enumerate(g)))
    omitted = g[1] + l0 + sum(dg[0, k] * f[k + 1] for k in range(N))

    center = sum((-1) ** k * v for k, v in enumerate(f))
    slope = f[0] / 2 - center / (2 * A) + c * g[0] + d * g[1] / 2
    level = capital_lambda + f[0] * ((1 + (1 + A * A).sqrt()) / (2 * A)).log()
    level += sum(f[k] * ((-1) ** k - (li ** k).real) / (2 * k)
                 for k in range(1, N + 1))
    level += g[0] * (d / 2).log() - sum(g[k] / k for k in range(1, K + 1))
    return f, g, omitted, slope, level


def check_positive(v):
    """Divide sum(v_k T_k) by 1-x and bound the quadratic and tail separately."""
    q = [-(1 + int(j > 0)) * sum((k - j) * v[k] for k in range(j + 1, len(v)))
         for j in range(len(v) - 1)]
    assert q[2] > 0
    assert q[0] - q[2] - q[1] ** 2 / (8 * q[2]) > sum(abs(u) for u in q[3:])


def verify():
    assert arb("1.56") < A < arb("1.57")
    assert arb("0.16") < a < arb("0.165")
    f, g, omitted, slope, level = solve_density()
    check_positive(f)
    check_positive([(-1) ** k * v for k, v in enumerate(g)])
    assert 0 < f[0] < arb("0.3")
    assert sum(abs(v) * rho ** (2 * k) for k, v in enumerate(f)) < 2
    assert sum(abs(v) * rho ** k for k, v in enumerate(g)) < 2
    err = 4 / (rho ** (2 * M) - 1)
    r = arb("0.31")
    df = err * N * (N + 1) + 4 * r ** (N + 1) * (N + 1 - r * N) / (1 - r) ** 2
    dg = 2 * err * K + abs(omitted) + arb(2) ** (1 - K)
    assert df < arb("3.5e-23") and dg < arb("1.7e-27")
    assert 3 * (1 + eta) * df < eta / 4
    assert 3 * (1 + eta) * dg < eta / 2
    assert capital_lambda + (arb(5) / 4).log() < arb(5) / 2

    assert (1 - eta) * slope + eta / 4 < delta
    assert (1 + eta) * slope - eta / 4 > delta
    lower = ((1 + eta) * level - 3 * eta) / (3 * log2)
    upper = ((1 - eta) * level + 3 * eta) / (3 * log2)
    assert arb("0.268850108041429475110") < lower < upper
    assert upper < arb("0.268850108041429475113")
    print("Level =", level.str(30))
    print("Residual bounds =", df.str(10), dg.str(10))
    print("Slope minus 3/8 =", (slope - delta).str(10))
    print("Lower comparison =", lower.str(27))
    print("Upper comparison =", upper.str(27))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so that the interval checks are active.")
    verify()
