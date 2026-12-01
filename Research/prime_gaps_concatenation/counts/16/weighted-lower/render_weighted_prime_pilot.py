"""Generate the grouped prime weights of the complete rank family in the 99,999 pilot."""
from bisect import bisect_right
from math import isqrt
from pathlib import Path
import sys
root=Path(sys.argv[1])
graph=(root/'graph.bin').read_bytes()
terms=(root/'receipts.terms').read_bytes()
dels=(root/'deletions.bin').read_bytes()
x,cut,root_id,target=map(int,(root/'answers').read_text().split())
assert x==99999 and root_id==61
def field(data,i,k):
    return int.from_bytes(data[i:i+k],'little')
nw=[0]*(len(graph)//28);nw[root_id]=1
lw=[0]*(len(terms)//18);dw=[0]*(len(dels)//21)
for row in reversed(range(len(nw))):
    for k,sign in [(20,1),(24,-1)]:
        ref=field(graph,28*row+k,4)
        if ref>=3<<30: arr,j=dw,ref-(3<<30)
        elif ref>=1<<31: arr,j=lw,ref-(1<<31)
        else:
            assert ref<row
            arr,j=nw,ref
        arr[j]=(arr[j]+sign*nw[row])%11
qs=[q for q in range(2,1000) if all(q%p for p in range(2,isqrt(q)+1))]
weights={};constant=0;direct=0
def add(q,v):weights[q]=(weights.get(q,0)+v)%11
for i,coeff in enumerate(dw):
    a=21*i
    x,lo,hi,val,kind=[field(dels,a+j,k) for j,k in [(0,7),(7,3),(10,3),(13,7),(20,1)]]
    if kind==2:continue
    direct+=coeff*val
    if kind==0:
        add(hi,coeff);add(lo,-coeff)
    elif kind==1:
        for j in range(bisect_right(qs,lo),bisect_right(qs,hi)):
            t=x//qs[j]
            if t:
                constant+=coeff
                if t>=qs[j]:
                    constant-=coeff*j
                    add(t,coeff)
    else:raise ValueError(kind)
pts={k:v for k,v in weights.items() if v}
top=max(pts)+1
assert top==182 and len(pts)==42 and direct%11==8
raw=sum(v*16**k for k,v in pts.items())
flag=sum(2**p for p in qs if p<top)
ranks=sum(v*bisect_right(qs,k) for k,v in pts.items())
assert (ranks+constant-direct)%11==0
blocks=[]
out=['import PrimeWeightBlocks','import Mathlib.Data.ZMod.Basic','','namespace FiroozCount.PrimeWeights.Pilot','open Finset','open scoped BigOperators','',f'def weight (t : ℕ) : ZMod 11 := ((({hex(raw)} : ℕ) >>> (4*t)) % 16 : ℕ)',f'def primeMask (t : ℕ) := ({hex(flag)} : ℕ).testBit t','',f'theorem mask_correct : ∀ i : Fin {top}, primeMask i.val = decide i.val.Prime := by decide +kernel','']
for s in range(0,top,32):
    n=min(top-s,32)
    mass=sum(pts.get(k,0) for k in range(s,s+n))%11
    primes=bisect_right(qs,s+n-1)-bisect_right(qs,s-1)
    dot=sum(pts.get(k,0)*(bisect_right(qs,k)-bisect_right(qs,s-1)) for k in range(s,s+n))%11
    out.append(f'theorem block{s} : checkBlock weight primeMask {s} {n} = ⟨{mass},{primes%11},{dot}⟩ := by decide +kernel')
    blocks.append((s,n))
out+=['',f'theorem full : checkBlock weight primeMask 0 {top} = ⟨{sum(pts.values())%11},{bisect_right(qs,top-1)%11},{ranks%11}⟩ := by']
for s,n in reversed(blocks[1:]):
    out.append(f'  rw [checkBlock_append (a:={s}) (b:={n}), block{s}]')
out+=['  rw [block0]','  decide +kernel','',f'/-- The original weighted square and cubic losses contribute {direct%11} modulo eleven. -/',f'theorem rank_residue : ({constant%11} : ZMod 11) + (∑ i ∈ range {top}, weight i * (i.primeCounting : ZMod 11)) = {direct%11} := by',f'  have h := (checkBlock_sound weight primeMask 0 {top} (fun i hi => by simpa using mask_correct ⟨i,hi⟩)).2','  rw [full] at h','  simp only [Nat.zero_add] at h','  rw [← h]','  decide +kernel','','end FiroozCount.PrimeWeights.Pilot','#print axioms FiroozCount.PrimeWeights.Pilot.rank_residue']
Path(sys.argv[2]).write_text('\n'.join(out)+'\n')
print(f'{len(pts)} actual weights, {top} positions, {len(blocks)} independently checked blocks, constant {constant%11}, rank total {ranks%11}')
