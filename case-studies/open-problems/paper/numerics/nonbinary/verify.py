"""Bound the ternary Delsarte LP limit at relative distance 1/3.

See the nonbinary Delsarte section of the paper. Requires python-flint (tested 0.9.0).
"""

from flint import acb, arb, arb_mat, ctx


ctx.prec = 192
N, M = 32, 96
A = arb("0.929662088321820470698616961")
eta = arb("1e-21")
rho = arb(3) / 2
delta = arb(1) / 3
log3 = arb(3).log()


def lambda_squared(r):
    """Return lambda(z)^2 given r = A/z, with the branch analytic at r = 0."""
    return (r / (1 + (1 - r * r).sqrt())) ** 2


def solve_density():
    theta = [arb(2 * j + 1) / (2 * M) for j in range(M)]  # in units of pi
    y = [A * t.cos_pi() for t in theta]
    # f_0 = -sum_{k>=1} f_k, so C maps the unknowns to f(y_j/A).
    C = arb_mat([[(2 * k * t).cos_pi() - 1 for k in range(1, N + 1)]
                 for t in theta])
    I = arb_mat([[int(j == k) for k in range(N)] for j in range(N)])
    l1, l3 = [lambda_squared(acb(0, -A / h)).real for h in (1, 3)]
    lp = [lambda_squared(A * (x - acb(0, 1)) / (3 - acb(0, x))) for x in y]
    D = arb_mat([[(w ** k).real * 2 / M for w in lp]
                 for k in range(1, N + 1)])
    b = arb_mat([[2 * (l1 ** k - l3 ** k)] for k in range(1, N + 1)])
    g = (I - D * C).solve(b)
    f = [g[k, 0] for k in range(N)]
    f.insert(0, -sum(f))
    samples = C * g
    center = sum((-1) ** k * v for k, v in enumerate(f))
    integral = sum(samples[j, 0] * (3 - x * x) / (9 + x * x)
                   for j, x in enumerate(y)) / M
    slope_quad = arb(2) / 3 - (center / A + integral) / 2
    R = f[0] * ((3 + (9 + A * A).sqrt()) / (2 * A)).log()
    R += sum(f[k] * ((-1) ** k - l3 ** k) / (2 * k)
             for k in range(1, N + 1))
    return f, slope_quad, R


def verify():
    f, slope_quad, R = solve_density()
    assert arb("0.92") < A < arb("0.93")
    assert 0 < f[0] < arb("0.23")
    assert all((-1) ** k * v > 0 for k, v in enumerate(f))
    assert -f[1] > sum(k * k * f[k] for k in range(2, N + 1, 2))
    assert sum(abs(v) * rho ** (2 * k) for k, v in enumerate(f)) < 2
    assert R > 0 and (1 + eta) * R < log3
    assert (1 - eta) * R < rho.log() + arb(2).log() / 25

    # Uniform quadrature error for each integral and weighted Fourier tail.
    err = 4 / (rho ** (2 * M) - 1)
    r = arb(4) / 25
    tail = 5 * r ** (N + 1) * (N + 1 - N * r) / (1 - r) ** 2
    residual = err * N * (N + 1) + tail
    assert residual < arb("1.1e-24")
    assert 3 * (1 + eta) * residual < eta * A ** 2 / 9

    # The exact slope differs from slope_quad by at most err/2.
    lower_s = (1 + eta) * (slope_quad - err / 2) - 2 * eta / 3
    upper_s = (1 - eta) * (slope_quad + err / 2) + 2 * eta / 3
    assert 0 < lower_s < delta < upper_s
    lower = 1 - delta * (1 - (1 + eta) * R / log3) / lower_s
    upper = 1 - delta * (1 - (1 - eta) * R / log3) / upper_s
    assert arb("0.381073750406677719945") < lower
    assert upper < arb("0.381073750406677719947")
    print("R =", R.str(30))
    print("Weighted residual bound =", residual.str(10))
    print("Lower comparison =", lower.str(27))
    print("Upper comparison =", upper.str(27))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so that the interval checks are active.")
    verify()
