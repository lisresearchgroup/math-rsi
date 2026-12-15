"""Replace the selected incidences of the W(7) graph and join the new vertices."""

from itertools import combinations
from pathlib import Path

SOURCE = Path(__file__).parent / "inputs" / "spread1700.edges"


def read_source():
    g = [set() for _ in range(1700)]
    for row in SOURCE.read_text().splitlines():
        u, v = map(int, row.split())
        assert u < v and v not in g[u]
        g[u].add(v)
        g[v].add(u)
    assert all(len(row) == 9 for row in g)
    G = [
        tuple(sorted({(v - 800) // 2 for v in g[2 * p] if 800 <= v < 1600}))
        for p in range(400)
    ]
    assert all(len(row) == 8 for row in G)
    groups = [
        tuple(sorted(p // 2 for p in g[1600 + 2 * a] if p < 800)) for a in range(50)
    ]
    assert sorted(p for row in groups for p in row) == list(range(400))
    for a, pts in enumerate(groups):
        assert {p // 2 for p in g[1601 + 2 * a] if p < 800} == set(pts)
    return g, G, groups


def edge(g, u, v, add=True):
    if add:
        assert u != v and v not in g[u]
        g[u].add(v)
        g[v].add(u)
    else:
        g[u].remove(v)
        g[v].remove(u)


def extend(g, group, points):
    fresh = []
    for p in points:
        t = 1600 + 2 * group
        pins = (2 * p, 2 * p + 1, t, t + 1)
        z = len(g)
        g.append(set())
        fresh.append(z)
        for q in pins[:2]:
            twin = next(T for T in pins[2:] if T in g[q])
            edge(g, q, twin, False)
        for u in pins:
            edge(g, u, z)
    for u, v in combinations(fresh, 2):
        edge(g, u, v)
    return fresh


def materialize(selection, joins):
    g, _, groups = read_source()
    for a, pts in enumerate(selection):
        assert set(pts).issubset(groups[a])
        extend(g, a, pts)
    for i, j in joins:
        edge(g, 1700 + i, 1700 + j)
    return g
