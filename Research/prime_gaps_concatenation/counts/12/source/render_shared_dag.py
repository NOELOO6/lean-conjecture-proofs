"""Generate a fresh root trace using a verified larger prime-rank oracle."""
import re
from math import isqrt
from pathlib import Path
import render_dag
from render_wheel import parameters
from render_frozen import prime_counts


def main(directory,e,alpha,sample=False):
    w=Path(directory)
    render_dag.w=w
    x,y,r,_=parameters(e,alpha)
    if sample:
        # The complete smaller independent replay supplies both lookup theorems.
        base,largest=2880,43
        caps={11:2880,23:1920,43:960}
        shared=('InnerCert5','Inner5Table',316)
        name='SparseExample'
    else:
        assert e==12 and alpha==2
        base,largest=1048576,1021
        shared=('WordCert13','Word13Table',232077792)
        name='Extra12'
        primes=[p for p,flag in enumerate(prime_counts(isqrt(isqrt(x))+100)) if flag]
        caps={}
        stride=122880
        for i,p in enumerate(primes[:-1]):
            if p<23 or i%4:continue
            u=min(50_000_000,x//(y+1),x//(primes[i+1]**2))
            if u>base:caps[p]=((u+stride-1)//stride)*stride
    ph=render_dag.generate(e,'Word',name,base,largest,alpha,shared,caps)
    old=(w/f'Lmo{e}End.lean').read_text()
    assert re.search(fr'theorem final_sum : {ph}\+',old)
    out=old.replace(f'import Lmo{e}Phi',f'import Dag{e}Phi').replace(f'FiroozCount.Lmo{e}',f'FiroozCount.Transfer{e}').replace(' phi_result ',f' D{e}.phi_result ')
    assert f' D{e}.phi_result ' in out
    (w/f'Transfer{e}End.lean').write_text(out)


if __name__=='__main__':
    import sys
    main(Path.cwd(),12,2)
