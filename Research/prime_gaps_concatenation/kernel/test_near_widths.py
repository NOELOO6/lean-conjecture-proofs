from math import isqrt
from pathlib import Path
import subprocess as sp,sys
def primes(x):
    return [n for n in range(2,x+1) if all(n%d for d in range(2,isqrt(n)+1))]
def check(exe):
    bound=3000;ps=primes(bound);mods=[q for q in primes(47) if q>=7]
    top=2*len(str(bound))
    coeff={q:[(2,0)]*top for q in mods}
    target={}
    total=2
    for n,p in enumerate(ps[1:],2):
        width=len(str(p));need=len(str(n*p-1));total+=p
        covered=set()
        for q in mods:
            for d in range(1,top+1):
                a,b=coeff[q][d-1];c=pow(10,width,q);mult=pow(10,width+d,q)
                a=(a*mult+p)%q;b=(b*mult+c)%q
                coeff[q][d-1]=a,b
                if a==b==0 and d<=need:covered.add(d)
        if n>=16 and not (n%3==1 and total%3==0) and need-len(covered)<=2:
            target[n]=covered
    raw=sp.check_output([exe,str(bound),'47','1','2'],text=True,stderr=sp.DEVNULL)
    got={}
    for line in raw.splitlines():
        n=int(line.split()[0].split('=')[1])
        got[n]={i for i,f in enumerate(map(int,line.split(' factors ')[1].split()),1) if f}
    assert got==target,(len(got),len(target))
    print(len(got),'near-complete width covers agree with the direct computation')
if __name__=='__main__':check(sys.argv[1])
