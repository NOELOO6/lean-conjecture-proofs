"""Measure the number of replay nodes at actual fixed prime queries using several cutoffs."""
from bisect import bisect_right
from math import isqrt
from pathlib import Path
from tempfile import TemporaryDirectory
import re,subprocess as sp,sys
from render_forest import settings,configuration
from render_frozen import prime_counts
from render_wheel import parameters
def run(e,binary):
    x,y,a,fourth,_,*_=settings(e);ps=[p for p,b in enumerate(prime_counts(y)) if b]
    first=bisect_right(ps,a);pivot=bisect_right(ps,fourth)
    cutoffs=[fourth,isqrt(y),2*isqrt(y)]
    positions=sorted(set([first,pivot//4,pivot-4,2*pivot,len(ps)//3,len(ps)-8]))
    for grid,rank,chooser in [(50380800,1077203149,'current'),(201523200,2499993750,'wide'),(201523200,parameters(e,4)[3],'full')]:
        with TemporaryDirectory() as tmp:
            d=Path(tmp);caps=configuration(e,ps)
            for q in ps:
                if q>7071:break
                caps[q]=max(caps.get(q,0),grid)
            (d/'limits').write_text(''.join(f'{q} {v}\n' for q,v in sorted(caps.items())))
            for p in cutoffs:
                sizes=[]
                for lo in positions:
                    qs=ps[lo:lo+8]
                    (d/'roots').write_text(''.join(f'{x//q} {ps[bisect_right(ps,min(p,q-1))-1]}\n' for q in qs))
                    line=sp.check_output([binary,'sizes',str(y),str(rank),str(d/'limits'),str(d/'roots'),'/dev/null','/dev/null','37','6000000','jumps','16'],text=True)
                    sizes.append(int(re.search(r'(\d+) trace nodes',line)[1]))
                print(f'e={e} inputs={chooser} grid={grid} rank={rank} cutoff={p} starts={positions} nodes_per_eight={sizes}',flush=True)
if __name__=='__main__':run(int(sys.argv[1]),str(Path(sys.argv[2]).resolve()))
