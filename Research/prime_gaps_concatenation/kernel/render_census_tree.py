"""Reconstruct selected exact prime counts along a balanced tree of consecutive bounds."""
import json,re,sys
from pathlib import Path
from render_census_bounds import points

def write(w,low,end,total,table,anchor_module='PrimeCensusAnchors15End',anchor_ns='FiroozCount.PrimeCensusAnchors15',base=11603927040,span=122880,positive=False):
    w=Path(w)
    pattern='PositiveBatch*.json' if positive else 'CensusBounds*At*.json'
    rows=sorted((r for f in w.glob(pattern) for r in json.loads(f.read_text()) if low<=r[0] and r[1]<=end),key=lambda r:r[0])
    assert rows and rows[0][0]==low and rows[-1][1]==end and all(a[1]==b[0] for a,b in zip(rows,rows[1:]))
    coords=[low]+[r[1] for r in rows];rank=[total]
    for r in rows:rank.append(rank[-1]+r[2])
    desired={r[2]:r for r in points(table) if low<=r[2]<=end}
    assert desired and set(desired)<=set(coords)
    ns=f'ConfirmedCensus{low}To{end}';modules=sorted({r[3].split('.')[0] for r in rows})
    out=['import '+m for m in [('PrimeBatchCensus' if positive else 'CapsuleBounds'),*modules,anchor_module]]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000',('open FiroozCount.PrimeBatch' if positive else 'open FiroozCount.Wheel30'),'namespace '+ns]
    for j in [0,len(rows)]:
        k=(coords[j]-base)//span;assert base+span*k==coords[j]
        out.append(f'private theorem c{j} : Nat.count Nat.Prime {coords[j]}={rank[j]} := {anchor_ns}.tile{k}')
    tree={}
    def combine(a,b):
        if b==a+1:return rows[a][3]
        mid=(a+b)//2;l=combine(a,mid);r=combine(mid,b)
        name=f'b{a}_{b}';tree[a,b]=(mid,l,r)
        lower=f'Nat.count Nat.Prime {coords[a]}+{rank[b]-rank[a]} ≤ Nat.count Nat.Prime {coords[b]}'
        upper=f'Nat.count Nat.Prime {coords[b]}≤Nat.count Nat.Prime {coords[a]}+{rank[b]-rank[a]}'
        out.append(f'private theorem {name} : {lower if positive else upper} :=\n  {"join_positive_delta" if positive else "join_count_delta"} (a:={coords[a]}) (b:={coords[mid]}) (c:={coords[b]}) (u:={rank[mid]-rank[a]}) (v:={rank[b]-rank[mid]}) (w:={rank[b]-rank[a]}) {l} {r} (by decide)')
        return name
    # The outermost sum is unnecessary, since both endpoints are certified independently.
    n=len(rows)
    def propagate(a,b):
        if b<=a+1 or not any(c in desired for c in coords[a+1:b]):return
        m,l,r=tree[a,b];u=rank[m]-rank[a];v=rank[b]-rank[m]
        out.append(f'private theorem c{m} : Nat.count Nat.Prime {coords[m]}={rank[m]} :=\n  {"positive_midpoint" if positive else "midpoint_count"} (a:={coords[a]}) (b:={coords[m]}) (c:={coords[b]}) (lo:={rank[a]}) (mid:={rank[m]}) (hi:={rank[b]}) (u:={u}) (v:={v}) {l} {r} c{a} c{b} (by decide) (by decide)')
        propagate(a,m);propagate(m,b)
    if n>1:
        m=n//2;tree[0,n]=(m,combine(0,m),combine(m,n))
        propagate(0,n)
    for i,c in enumerate(coords):
        if c in desired:
            prime,_,_,value,_=desired[c];assert value==rank[i]
            out.append(f'theorem rank{prime} : ({c-1}:ℕ).primeCounting={rank[i]} := c{i}')
    out+=['end '+ns,'#print axioms '+ns+'.rank'+str(desired[max(desired)][0])]
    (w/(ns+'.lean')).write_text('\n'.join(out)+'\n')
    print(n,'checked interval bounds,',len(desired),'prime ranks, maximum depth',(n-1).bit_length(),flush=True)
    return ns
if __name__=='__main__':write(Path.cwd(),*map(int,sys.argv[1:4]),Path(sys.argv[4]))
