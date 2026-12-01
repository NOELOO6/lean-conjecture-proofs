"""Write checked Lean pages from a memory-mapped, untrusted binary trace."""
from pathlib import Path
from math import isqrt
from mmap import mmap,ACCESS_READ
import subprocess as sp
import re
import sys
import render_dag
from render_wheel import parameters
from render_frozen import prime_counts

class Rows:
    def __init__(self,data):
        self.data=data
    def __len__(self):
        return len(self.data)//28
    def __getitem__(self,section):
        begin,end,stride=section.indices(len(self))
        assert stride==1
        return [int.from_bytes(self.data[i*28:(i+1)*28],'little') for i in range(begin,end)]

def make(w,e,compiler):
    w=Path(w).resolve()
    render_dag.w=w
    alpha=4 if e==5 else 2
    x,y,r,_=parameters(e,alpha)
    primes=[q for q,z in enumerate(prime_counts(y)) if z]
    if e==5:
        shared=('InnerCert5','Inner5Table',316)
        name='SparseExample'
        caps={q:2880 for q in primes if q<=43}
    else:
        assert e==13
        shared=('WordCert14','Word14Table',1077203149)
        name='Extra13'
        caps={p:1105920 for p in primes if p<=1021}
        for i,p in enumerate(primes[:-1]):
            if p>isqrt(isqrt(x))+74:break
            if p<23 or i%4:continue
            u=min(x//(y+1),x//(primes[i+1]**2))
            if u>1105920:caps[p]=((u+122879)//122880)*122880
    limits=w/'linked-limits.txt'
    limits.write_text(''.join(f'{p} {c}\n' for p,c in sorted(caps.items())))
    binary=w/f'linked-{e}.bin'
    out=sp.check_output([str(Path(compiler).resolve()),str(x),str(y),str(shared[2]),str(limits),str(binary)],text=True)
    ph,length=map(int,out.split())
    with binary.open('rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as data:
        rows=Rows(data);assert length==len(rows)
        render_dag.write_trace(e,'Word',name,shared,x,y,shared[2],primes,ph,length-1,rows)
    old=(w/f'Lmo{e}End.lean').read_text()
    assert re.search(fr'theorem final_sum : {ph}\+',old)
    out=old.replace(f'import Lmo{e}Phi',f'import Dag{e}Phi').replace(f'FiroozCount.Lmo{e}',f'FiroozCount.Transfer{e}').replace(' phi_result ',f' D{e}.phi_result ')
    assert f' D{e}.phi_result ' in out
    (w/f'Transfer{e}End.lean').write_text(out)

if __name__=='__main__':
    make(Path(sys.argv[1]),int(sys.argv[2]),sys.argv[3])
