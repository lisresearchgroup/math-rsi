"""Shared construction on the eight branches of the order-585 polarity graph."""

from collections import deque
from itertools import combinations, product
from pathlib import Path

SOURCE = Path(__file__).parent / "inputs" / "polarity585.adj"


def source(path):
    g = {}
    with path.open() as lines:
        for line in lines:
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            u, *row = map(int, line.split())
            g.setdefault(u, set())
            for v in row:
                g[u].add(v)
                g.setdefault(v, set()).add(u)
    return g


def distances(g, u):
    d = {u: 0}
    q = deque([u])
    while q:
        v = q.popleft()
        for w in g[v]:
            if w not in d:
                d[w] = d[v] + 1
                q.append(w)
    return d


def plane(q):
    def normalized(v):
        i = next(x for x in v if x)
        return tuple((x * pow(i, -1, q)) % q for x in v)

    points = sorted({normalized(v) for v in product(range(q), repeat=3) if any(v)})
    lines = [
        frozenset(
            i for i, x in enumerate(points) if sum(a * b for a, b in zip(x, f)) % q == 0
        )
        for f in points
    ]
    return points, lines


def build(g, blocks, hub_count, extra_abs):
    absolute = {a for a in g if len(g[a]) == 8}
    root = min(absolute)
    d = distances(g, root)
    levels = [sorted(u for u in g if d[u] == k) for k in range(4)]
    assert list(map(len, levels)) == [1, 8, 64, 512]
    owner = {b: i for i, b in enumerate(levels[1])}
    for v in levels[2]:
        parent = set(levels[1]) & g[v]
        assert len(parent) == 1
        owner[v] = owner[next(iter(parent))]
    n = 0
    copies = {}
    for v in sorted(set(g) - {root}):
        count = (
            len(blocks[owner[v]])
            if d[v] <= 2
            else (1 + extra_abs if v in absolute else 1)
        )
        copies[v] = list(range(n, n + count))
        n += count
    hubs = list(range(n, n + hub_count))
    graph = [set() for _ in range(n + hub_count)]

    def add(u, v):
        assert u != v
        graph[u].add(v)
        graph[v].add(u)

    for a, row in g.items():
        for b in row:
            if a >= b or root in (a, b):
                continue
            pairs = (
                zip(copies[a], copies[b])
                if d[a] <= 2 and d[b] <= 2
                else product(copies[a], copies[b])
            )
            for u, v in pairs:
                add(u, v)
    for v in levels[2]:
        for a, b in combinations(copies[v], 2):
            add(a, b)
    for i, v in enumerate(levels[1]):
        for b, block in zip(copies[v], blocks[i]):
            for h in block:
                add(b, hubs[h])
    return graph, dict(
        hubs=hubs,
        branches=[copies[v] for v in levels[1]],
        children=[[copies[v] for v in levels[2] if owner[v] == i] for i in range(8)],
        exterior=[copies[v] for v in levels[3]],
    )


def graph813():
    points, lines = plane(3)
    blocks = [[line for line in lines if i in line] for i in range(8)]
    graph, _ = build(source(SOURCE), blocks, len(points), 0)
    return graph
