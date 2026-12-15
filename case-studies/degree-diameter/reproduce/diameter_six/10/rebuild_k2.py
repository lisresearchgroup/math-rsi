"""Apply the four paid exterior edges and physical arm assignments to the public graph."""
import argparse
import lzma
from pathlib import Path

def table(p):
    with Path(p).open() as f:
        for L in f:
            if L.strip():yield list(map(int,L.split()))

def rebuild(source, ports, groups, payment, arms, target):
    read=lzma.open if str(source).endswith('.xz') else open
    graph=[]
    with read(source,'rt') as f:
        for i,l in enumerate(f):
            label,*r=map(int,l.split())
            assert label==i and len(set(r))==10 and label not in r
            graph.append(set(r))
    assert len(graph)==137234
    old=len(graph);graph.append(set())
    def cut(a,b):
        graph[a].remove(b);graph[b].remove(a)
    def add(a,b):
        assert a!=b and b not in graph[a] and a not in graph[b]
        graph[a].add(b);graph[b].add(a)
    new_assignment={g:r for g,*r in table(arms)}
    geom={g:(c,r) for g,c,*r in table(groups)}
    assert len(new_assignment)==len(geom)==729
    for t,g,*data in table(ports):
        members,previous=data[:7],data[7:]
        c,geo=geom[g]
        assert c==members[0] and len(geo)==10 and len(set(previous))==6
        choices=new_assignment[g];assert len(set(choices))==len(choices)==6
        def owned(values):return {a:f for a,f in zip(values,members[1:])}
        original,assigned=owned(previous),owned(choices)
        for a,v in enumerate(geo):
            cut(original.get(a,c),v)
            add(assigned.get(a,c),v)
    price=list(table(payment))
    assert len(price)==5 and len({v for pair in price for v in pair})==10 and price[0][1]==58663
    for a,b in price:
        cut(a,b);add(a,old);add(b,old)
    assert all(len(ns)==10 for ns in graph)
    m=0
    with open(target,'w') as out:
        for a,row in enumerate(graph):
            for b in sorted(row):
                assert a in graph[b]
                if a<b:
                    print(a,b,file=out);m+=1
    assert m==686175
    print('reconstructed',len(graph),'vertices',m,'edges','all degree ten')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    for name in ('source','ports','groups','payment','arms','output'):p.add_argument(name)
    a=p.parse_args();rebuild(a.source,a.ports,a.groups,a.payment,a.arms,a.output)
