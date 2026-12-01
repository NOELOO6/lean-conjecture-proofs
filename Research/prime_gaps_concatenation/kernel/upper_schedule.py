"""Partition all previously unchecked prime-pair bands by their short-side work."""
from bisect import bisect_right
from math import isqrt
from pathlib import Path
import json,re,sys
from render_ranges import paired
from render_frozen import prime_counts
from render_wheel import parameters
from render_hyper_rows import generate

def plan(e):
    x,y,_,_=parameters(e,4)
    z=y//4;a=isqrt(isqrt(x));b=isqrt(x//y)
    primes=[q for q,flag in enumerate(prime_counts(y)) if flag]
    first=primes[bisect_right(primes,a)]
    entries=[]
    def record(lo,hi,label=None):
        assert hi>lo
        name=label or f'Upper{e}P{lo}'
        entries.append((lo,hi,name))
    record(a,first,f'Band{e}First')
    def subdivide(l,r):
        left=l;cost=0
        for i in range(bisect_right(primes,l),bisect_right(primes,r)):
            p=primes[i]
            cost+=max(16,bisect_right(primes,min(y,isqrt(x//p)))-i)
            # The first fresh band tests the larger lookup pages before the remaining bands run.
            target=95000 if len(entries)==1 else 1400000
            if cost>=target and p<r:
                record(left,p);left=p;cost=0
        if left<r:record(left,r)
    subdivide(first,b-65);record(b-65,b+65,f'Band{e}Bridge')
    subdivide(b+65,z-2000);record(z-2000,z,f'Band{e}Top')
    assert all(entries[i][1]==entries[i+1][0] for i in range(len(entries)-1))
    return entries

def source(w,e,job):
    x,y,_,_=parameters(e,4);fresh=[b for b in plan(e) if b[2].startswith('Upper')]
    lo,hi,name=fresh[job]
    generate(w,e,4,96,3072,clipped=True,interval=(lo,hi),label=name,
             lookup=('Word13Table','WordCert13',232077792),fast_dense=True,max_primes=4)
    return name

def assemble(w,e):
    x,y,_,_=parameters(e,4);rows=[];names=[];lines=[]
    for lo,hi,name in plan(e):
        text=(w/(name+'Result.lean')).read_text()
        match=re.search(r'theorem '+name+r'Exact : layerSum (\d+) (\d+) (\d+) (\d+)=\((-?\d+):ℤ\)',text)
        if not match:raise ValueError(name)
        xx,yy,start,n,v=map(int,match.groups());assert (xx,yy,start,n)==(x,y,lo+1,hi-lo)
        names.append(name+'Result');rows.append((start,n,v,name+'Exact'))
    def merge(a,b):
        l,al,lv,lh=a;start,bl,rv,rh=b;assert l+al==start
        n=al+bl;name=f'completeBand{l}_{n}';val=lv+rv
        lines.append(f'theorem {name} : layerSum {x} {y} {l} {n}=({val}:ℤ) := layer_join {x} {y} {l} {al} {bl} ({lv}:ℤ) ({rv}:ℤ) {lh} {rh}')
        return l,n,val,name
    lo,n,v,h=paired(rows,merge)
    lines.append(f'theorem complete_upper : layerSum {x} {y} {lo} {n}=({v}:ℤ) := {h}')
    ns=f'FiroozCount.Lmo{e}'
    (w/f'Upper{e}Complete.lean').write_text('\n'.join('import '+m for m in names)+f'\nnamespace {ns}\n'+'\n'.join(lines)+f'\nend {ns}\n#print axioms {ns}.complete_upper\n')
    print(lo,n,v)
if __name__=='__main__':
    e=int(sys.argv[1]);op=sys.argv[2]
    if op=='lookup':print([t for t in plan(e) if t[2].startswith('Upper')][int(sys.argv[3])][2])
    if op=='generate':source(Path.cwd(),e,int(sys.argv[3]))
    if op=='audit':assemble(Path.cwd(),e)
    if op=='count':print(sum(t[2].startswith('Upper') for t in plan(e)))
