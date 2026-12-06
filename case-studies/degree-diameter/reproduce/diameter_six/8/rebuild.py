"""Move actual geometric arms and insert flags on the final spread line."""
import argparse
import lzma
from pathlib import Path

def rows(path):
    with Path(path).open() as data:
        for line in data:
            if line.strip():yield list(map(int,line.split()))

def construct(source,graph_dir,assignment,cut_file,bare_slot,target,placement_file=None):
    reader=lzma.open if str(source).endswith('.xz') else open
    graph=[]
    with reader(source,'rt') as data:
        for u,line in enumerate(data):
            idx,*neighbors=map(int,line.split())
            assert idx==u and u not in neighbors and len(set(neighbors))==len(neighbors)
            graph.append(set(neighbors))
    n=len(graph);width=len(graph[0]);assert all(len(a)==width for a in graph)
    def cut(u,v):
        graph[u].remove(v);graph[v].remove(u)
    def link(a,b):
        assert a!=b and b not in graph[a] and a not in graph[b]
        graph[a].add(b);graph[b].add(a)
    physical={}
    for u,raw,g,r in rows(graph_dir/'VERTICES.tsv'):physical[g,r]=raw
    old={g:a for g,*a in rows(graph_dir/'OLD_ARMS.tsv')}
    new={g:a for g,*a in rows(assignment)}
    terminal = new.pop(len(old), [bare_slot])
    assert old.keys()==new.keys()
    added=len(terminal)
    assert len(set(terminal))==added and all(0<=a<width for a in terminal)
    graph.extend(set() for _ in terminal)
    sites={g:(c,ports) for g,c,*ports in rows(graph_dir/'GROUPS.tsv')}
    placement=dict(rows(placement_file)) if placement_file else {g:g for g in old}
    assert set(placement)==set(old)==set(placement.values())
    for g,(c,ports) in sites.items():
        assert len(ports)==width and physical[g,0]==c
        choices=old[g]
        assert len(choices)==len(set(choices))
        owner={arm:physical[g,r+1] for r,arm in enumerate(choices)}
        for j,v in enumerate(ports):cut(owner.get(j,c),v)
    for g,choices in new.items():
        assert len(choices)==len(old[g])==len(set(choices))
        owner={arm:physical[g,r+1] for r,arm in enumerate(choices)}
        _,ports=sites[placement[g]]
        for j,v in enumerate(ports):link(owner.get(j,physical[g,0]),v)
    tag,c,*ports=(graph_dir/'UNEXPANDED.tsv').read_text().splitlines()[0].split()
    c=int(c)
    assert tag=='kept' and len(ports)==width
    for i,slot in enumerate(terminal):
        u=int(ports[slot]);cut(c,u);link(n+i,u)
        link(c,n+i)
        for j in range(i):link(n+j,n+i)
    for payment in rows(cut_file):
        if len(payment)==2:
            assert added==1
            a,b=payment;first=second=1
        else:
            a,b,first,second=payment
        assert 1<=first<=added and 1<=second<=added
        cut(a,b);link(a,n+first-1);link(b,n+second-1)
    assert all(len(a)==width for a in graph)
    m=0
    with open(target,'w') as out:
        for u,neighbors in enumerate(graph):
            for v in sorted(neighbors):
                assert u in graph[v]
                if u<v:print(u,v,file=out);m+=1
    assert 2*m==width*len(graph)
    print('actual vertices',len(graph),'edges',m,'all degrees',width,'old groups changed',
          sum(old[g]!=new[g] for g in old))
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('source',type=Path);p.add_argument('source_tables',type=Path)
    p.add_argument('arms');p.add_argument('cuts');p.add_argument('slot',type=int);p.add_argument('output');p.add_argument('--placement',type=Path)
    a=p.parse_args();construct(a.source,a.source_tables,a.arms,a.cuts,a.slot,a.output,a.placement)
