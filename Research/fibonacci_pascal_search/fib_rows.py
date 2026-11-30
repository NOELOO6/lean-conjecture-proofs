"""Plan exact modular elimination of signed coefficients in Pascal's triangle."""
from math import comb,gcd,log2
from functools import reduce
from pathlib import Path
import sys
def eliminate(n):
    w=[comb(n,k) for k in range(n//2+1)]
    ps=[j for j in range(2,n+1) if all(j%i for i in range(2,int(j**.5)+1))]
    groups=[]
    active=set(range(len(w)))
    while len(active)>7:
        g=reduce(gcd,(w[i] for i in active))
        opts=[]
        for p in ps:
            h={i for i in active if w[i]//g%p}
            rem=active-h
            if len(h)>9 or len(rem)<1: continue
            gh=reduce(gcd,(w[i] for i in rem))//g
            opts.append((log2(gh)/len(h),-len(h),tuple(sorted(h))))
        if opts: ids=max(opts)[2]
        else:
            ids=tuple(sorted(active,key=lambda i:(w[i],i))[:min(5,len(active)-7)])
        groups.append(ids)
        active.difference_update(ids)
    groups.append(tuple(sorted(active)))
    return w,groups
def make(n):
 w,groups=eliminate(n)
 f,g=0,1
 for _ in range(n):f,g=g,f+g
 out=[f'{n} {f} {(n+2)//3+2} {len(groups)}']
 for d,gr in enumerate(groups):
    rest=sum(groups[d:],())
    base=reduce(gcd,(w[i] for i in rest))
    nbase=reduce(gcd,(w[i] for i in rest if i not in gr),0)
    out.append(f'{base} {nbase//base} {len(gr)}')
    out.extend(f'{i} {w[i]//base} {1 if i*2==n else 2}' for i in gr)
 return '\n'.join(out)+'\n'
if __name__=='__main__':
 p=Path(__file__).parent/'fib-plans';p.mkdir(exist_ok=True)
 for n in map(int,sys.argv[1:]):(p/f'{n}.txt').write_text(make(n))
