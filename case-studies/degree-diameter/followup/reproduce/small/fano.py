"""Use Fano-plane hubs and the saved child-sharing and edge repairs for order 731."""

from itertools import chain

from polarity import SOURCE, build, plane, source


def starting():
    pts, lines = plane(2)
    blocks = [[set(v) for v in lines if j in v] for j in [0, 1, 2, 3, 4, 5, 6, 0]]
    q = blocks[-1]
    a, b = (min(q[i] - {0}) for i in [1, 2])
    q[0] = (q[0] - {0}) | {a, b}
    assert all(
        x & y
        for i, g in enumerate(blocks)
        for j, k in enumerate(blocks)
        if i != j
        for x in g
        for y in k
    )
    assert all(set.union(*t) == set(range(7)) for t in blocks)
    g, lab = build(source(SOURCE), blocks, 7, 0)
    return g, lab, blocks


def attach(g, x, y):
    assert y != x and y not in g[x]
    g[x].add(y)
    g[y].add(x)


def remove(g, x):
    for y in sorted(g[x]):
        g[y].remove(x)
    g[x].clear()


def construction(deleted, choice=0, which=0, branch_index=7):
    g, lab, blocks = starting()
    kids = lab["children"][branch_index]
    upper = lab["branches"][branch_index]
    z0 = kids[which][0]
    external = sorted(g[z0] & set(chain.from_iterable(lab["exterior"])))
    assert len(external) == 8
    rem = [i for i in range(8) if i != which]
    dead = {z0}
    remove(g, z0)
    for j, (k, ext) in enumerate(zip(rem, external[:7])):
        z, x, y = kids[k]
        if choice >> j & 1:
            x, y = y, x
        lostparent = upper[2] if choice >> j & 1 else upper[1]
        g[z].remove(x)
        g[x].remove(z)
        attach(g, z, ext)
        if j in deleted:
            dead.add(x)
            remove(g, x)
            attach(g, y, lostparent)
    hub = next(v for v in sorted(g[upper[0]] & set(lab["hubs"])) if len(g[v]) < 11)
    attach(g, hub, external[7])
    return g, lab, dead


def relabel(g, dead):
    alive = sorted(set(range(len(g))) - dead)
    pos = {u: i for i, u in enumerate(alive)}
    return [{pos[v] for v in g[u]} for u in alive]


def graph731(recipe):
    graph, _, deleted = construction(
        set(recipe["deleted"]), recipe["choice"], recipe["which"]
    )
    for u, v in recipe["additions"]:
        attach(graph, u, v)
    return relabel(graph, deleted)
