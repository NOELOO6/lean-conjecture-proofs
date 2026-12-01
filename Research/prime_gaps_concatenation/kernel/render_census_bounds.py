"""Generate exact prime-count increment bounds at the original sparse query endpoints."""
from bisect import bisect_left,bisect_right
from pathlib import Path
import json,re,sys

def slot(v):
    rem=v%30
    return 8*(v//30)+sum(x<rem for x in [1,7,11,13,17,19,23,29])

def points(path):
    return [tuple(map(int,l.split())) for l in path.read_text().splitlines()[1:]]

def split_literals(text,max_digits=768):
    def split(m):
        v=m[0][2:]
        def rec(s):
            if len(s)<=max_digits:return '0x'+s
            left=len(s)//2
            return '('+rec(s[left:])+' + ('+rec(s[:left])+' <<< '+str(4*(len(s)-left))+'))'
        return rec(v)
    return re.sub(r'0x[0-9a-fA-F]+',split,text)

def make(w,width,starts,where,table,compressed=True):
    assert width%16==0 and starts
    lanes=width//16;ns='CensusBounds'+str(width)+'At'+str(starts[0])
    factors='FactorPacket'+str(width)+'At'+str(starts[0])
    proof=w/(factors+'.lean')
    if compressed:proof.write_text(split_literals(proof.read_text()))
    observed=points(table)
    ends=[r[2] for r in observed];assert ends==sorted(ends)
    out=[f'import {factors}','import CapsuleBounds','open FiroozCount FiroozCount.Wheel30','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]
    facts=[]
    for j,start in enumerate(starts):
        left=30*start;right=left+30*(width//8)
        mask=int((where/f'{start}.txt').read_text().splitlines()[2],0)
        cuts=[left]+ends[bisect_right(ends,left):bisect_left(ends,right)]+[right]
        for lo,hi in zip(cuts,cuts[1:]):
            a,b=slot(lo)-8*start,slot(hi)-8*start
            count0=(mask%2**a).bit_count();count1=(mask%2**b).bit_count();delta=count1-count0
            name=f'bound{lo}_{hi}'
            out.extend([f'theorem {name} : Nat.count Nat.Prime {hi}≤Nat.count Nat.Prime {lo}+{delta} := by',
                f'  have h:=capsule_bound (start:={start}) (lanes:={lanes}) (lo:={lo}) (hi:={hi}) (left:={a}) (right:={b}) (nleft:={count0}) (nright:={count1})',
                f'    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) {factors}.good{j} (by decide +kernel) (by decide +kernel)',
                '  exact capsule_delta h (by decide)'])
            facts.append([lo,hi,delta,ns+'.'+name])
    out+=['end '+ns,'#print axioms '+facts[-1][-1]]
    (w/(ns+'.lean')).write_text('\n'.join(out)+'\n')
    (w/(ns+'.json')).write_text(json.dumps(facts)+'\n')
    print(f'{ns}: {len(facts)} interval bounds, {sum(r[2] for r in facts)} prime candidates',flush=True)
    return ns

def join(w,low,end,total,table,anchor_module="PrimeCensusAnchors15End",anchor_namespace="PrimeCensusAnchors15",base=11603927040,span=122880):
    inp=sorted((r for f in w.glob('CensusBounds*At*.json') for r in json.loads(f.read_text()) if low<=r[0] and r[1]<=end),key=lambda r:r[0])
    assert inp[0][0]==low and inp[-1][1]==end and all(a[1]==b[0] for a,b in zip(inp,inp[1:]))
    n=len(inp); cum=[0]
    for _,_,delta,_ in inp:cum.append(cum[-1]+delta)
    actual={r[2]:r for r in points(table) if low<=r[2]<=end}
    ns=f'ConfirmedCensus{low}To{end}'
    out=['import '+s for s in sorted({r[3].split('.')[0] for r in inp})]+['import '+anchor_module,'open FiroozCount FiroozCount.Wheel30','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]
    # The anchors count primes strictly below the two integer endpoints.
    for where,k,val,name in [(low,(low-base)//span,total,'left'),(end,(end-base)//span,total+cum[-1],'right')]:
        assert base+span*k==where
        out+= [f'private theorem {name} : Nat.count Nat.Prime {where}={val} := {anchor_namespace}.tile{k}']
    for i,(l,r,d,lemma) in enumerate(inp):
        step=lemma if i==0 else f'join_capsule_bounds (a:={low}) (b:={l}) (c:={r}) (u:={cum[i]}) (v:={d}) up{i} {lemma}'
        out.extend([f'private theorem up{i+1} : Nat.count Nat.Prime {r}≤Nat.count Nat.Prime {low}+{cum[i+1]} :=',
                    f'  {step}'])
    for i in reversed(range(n)):
        l,r,d,lemma=inp[i]
        step=lemma if i==n-1 else f'join_capsule_bounds (a:={l}) (b:={r}) (c:={end}) (u:={d}) (v:={cum[-1]-cum[i+1]}) {lemma} dn{i+1}'
        out.extend([f'private theorem dn{i} : Nat.count Nat.Prime {end}≤Nat.count Nat.Prime {l}+{cum[-1]-cum[i]} :=',
                    f'  {step}'])
    encoded=[]
    for i,(_,r,_,_) in enumerate(inp,1):
        if r not in actual:continue
        if r==end:
            prime,_,_,rank,loss=actual[r];assert rank==total+cum[-1]
            out.extend([f'theorem rank{prime} : ({r-1}:ℕ).primeCounting={rank} := right']);encoded.append((prime,rank,loss));continue
        prime,ind,_,rank,loss=actual[r];assert rank==total+cum[i]
        out.extend([f'theorem rank{prime} : ({r-1}:ℕ).primeCounting={rank} := by',
                    f'  change Nat.count Nat.Prime {r}={rank}',f'  have l:=up{i}; have h:=dn{i}', '  rw [left] at l; rw [right] at h','  exact anchor_squeeze l h (by decide) (by decide)'])
        encoded.append((prime,rank,loss))
    assert encoded
    out.extend(['end '+ns,'#print axioms '+ns+'.rank'+str(encoded[-1][0])])
    (w/(ns+'.lean')).write_text('\n'.join(out)+'\n')
    print(f'{ns}: {len(encoded)} sparse quotient ranks, {n} certified consecutive intervals, first and last {encoded[0]} {encoded[-1]}',flush=True)
    return ns
if __name__=='__main__':
    if sys.argv[1]=='part':
        width,start,num=map(int,sys.argv[2:5]);make(Path.cwd(),width,[start+i*(width//8) for i in range(num)],Path(sys.argv[5]),Path(sys.argv[6]))
    else:join(Path.cwd(),int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]),Path(sys.argv[5]))
