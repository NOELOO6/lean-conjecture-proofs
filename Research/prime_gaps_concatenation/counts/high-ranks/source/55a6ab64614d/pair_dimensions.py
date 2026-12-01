"""Measure nonterminal nodes for whole rows at successive prime partners."""
from bisect import bisect_right
from math import isqrt
from pathlib import Path
from tempfile import TemporaryDirectory
import re,subprocess as sp,sys
from render_forest import settings,configuration
from render_frozen import prime_counts
def measure(e,binary,fast=False):
    x,y,a,fourth,cap,*_=settings(e);ps=[p for p,b in enumerate(prime_counts(y)) if b]
    s=isqrt(y);first=bisect_right(ps,s);end=bisect_right(ps,fourth)
    cutoffs=[first,(first+end)//2,end-1] if fast else sorted(set(first+(end-first-1)*j//6 for j in range(7)))
    for grid in ([50380800] if fast else [50380800,201523200]):
        with TemporaryDirectory() as tmp:
            d=Path(tmp);caps=configuration(e,ps)
            for q in ps:
                if q>7071:break
                caps[q]=max(caps.get(q,0),grid)
            (d/'limits').write_text(''.join(f'{q} {v}\n' for q,v in sorted(caps.items())))
            for k in cutoffs:
                r=ps[k];q0=k+1;total=0
                for lo in range(q0,len(ps),4096):
                    (d/'roots').write_text(''.join(f'{x//(r*q)} {ps[k-1]}\n' for q in ps[lo:lo+4096]))
                    line=sp.check_output([binary,'sizes',str(y),str(cap),str(d/'limits'),str(d/'roots'),'/dev/null','/dev/null','37','6000000','jumps','16'],text=True)
                    total+=int(re.search(r'(\d+) trace nodes',line)[1])
                print(f'e={e} grid={grid} r={r} partners={len(ps)-q0} total_nodes={total}',flush=True)
if __name__=='__main__':measure(int(sys.argv[1]),str(Path(sys.argv[2]).resolve()),len(sys.argv)>3)
