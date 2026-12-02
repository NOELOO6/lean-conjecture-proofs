"""Generate increasing prime lists and an independently checked inverse for a whole list."""
from functools import lru_cache
from math import gcd,isqrt,prod
from pathlib import Path
import subprocess as sp
import sys


def split(xs,combine):
    if len(xs)==1:return xs[0]
    k=len(xs)//2
    return combine(split(xs[:k],combine),split(xs[k:],combine))


def literal(n):
    def chunks(s):
        if len(s)<=512:return '0x'+s
        k=len(s)//2
        return '('+chunks(s[k:])+' + ('+chunks(s[:k])+' <<< '+str(4*(len(s)-k))+'))'
    return chunks(f'{n:x}')


@lru_cache(maxsize=1)
def common():
    rs=[r for r in range(1,210) if gcd(210,r)==1]
    return 210*split([prod(210*j+r for r in rs) for j in range(1028)],int.__mul__)


def trial(w):
    (w/'CensusTrialProduct.lean').write_text('module\npublic import PrimeBatchCensus\n@[expose] public section\nnamespace FiroozCount.PrimeBatch\n'
        +'set_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
        +'def divisor : ℕ := '+literal(common())+'\n'
        +'theorem divisor_eq : divisor=trialProduct := by decide +kernel\n'
        +'end FiroozCount.PrimeBatch\n#print axioms FiroozCount.PrimeBatch.divisor_eq\n')


def primes(lo,hi):
    size=isqrt(hi)+1
    flags=bytearray(b'\x01')*(size+1);flags[:2]=b'\0\0'
    for i in range(2,isqrt(size)+1):
        if flags[i]:flags[i*i::i]=b'\0'*len(flags[i*i::i])
    out=bytearray(b'\x01')*(hi-lo)
    for p,s in enumerate(flags):
        if not s:continue
        k=max(p*p,(lo+p-1)//p*p)-lo
        if k<len(out):out[k::p]=b'\0'*len(out[k::p])
    return [lo+j for j,b in enumerate(out) if b and lo+j>=2]


def witnesses(ps,lo,binary,size=32):
    assert ps
    tree=[]
    for i in range(0,len(ps),size):
        group=ps[i:i+size];base=lo if i==0 else ps[i-1]+1;last=base;bits=0
        for j,p in enumerate(group):
            gap=p-last;assert 0<=gap<4096
            bits+=gap<<(12*j);last=p+1
        tree.append(f'Batch.word {base} {len(group)} 0x{bits:x}')
    product=split(ps,int.__mul__)
    data=f'{common():x} {product:x}\n'
    inv=int(sp.check_output([str(binary)],input=data,text=True),16)
    assert common()*inv%product==1
    expression=split(tree,lambda a,b:'Batch.join ('+a+') ('+b+')')
    return expression,literal(inv)


def bound(w,lo,hi,binary,size=32):
    ps=primes(lo,hi)
    expression,inverse=witnesses(ps,lo,binary,size)
    ns=f'PrimesBetween{lo}And{hi}'
    source=f'''import CensusTrialProduct
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeBatch.{ns}
private def batch : Batch := {expression}
private def inverse : ℕ := {inverse}
theorem lower : Nat.count Nat.Prime {lo} + {len(ps)} ≤ Nat.count Nat.Prime {hi} :=
  count_lower (b:=batch) (divisor:=divisor) (product:=batch.eval.product) (inv:=inverse)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) rfl
    (by decide) (by decide) divisor_eq (by decide +kernel)
end FiroozCount.PrimeBatch.{ns}
#print axioms FiroozCount.PrimeBatch.{ns}.lower
'''
    (w/(ns+'.lean')).write_text(source)
    print(ns,len(ps),'primes in',hi-lo,'integers,',len(source),'source bytes',flush=True)
    return ns


if __name__=='__main__':
    w=Path.cwd()
    if sys.argv[1]=='trial':trial(w)
    else:bound(w,*map(int,sys.argv[2:4]),Path(sys.argv[4]).resolve())
