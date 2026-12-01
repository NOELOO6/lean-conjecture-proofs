"""Measure the tradeoff between tile coverage, cubic lookup work, and the final two prime sums."""
from pathlib import Path
from bisect import bisect_right
from tempfile import TemporaryDirectory
import math,re,subprocess as sp,sys
from render_forest import settings,configuration
from render_frozen import prime_counts
def run(e,binary):
    x,y,a,*_=settings(e);ps=[q for q,flag in enumerate(prime_counts(y)) if flag]
    start=bisect_right(ps,a);end=len(ps)
    positions=[start,32,*[bisect_right(ps,q) for q in (641,2000,5500,10000,30000,80000,200000,500000) if q<y],end-8]
    plans=[(201523200,7071,16,11603983879),(201523200,14197,16,11603983879),
           (501350400,7071,16,11603983879),(1006141440,7071,16,11603983879),
           (1006141440,31720,16,11603983879),(2013265920,7071,16,11603983879),
           (2013265920,44880,16,11603983879),(201523200,7071,64,11603983879),
           (201523200,7071,16,46420000000)]
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        for grid,depth,cubic,rank in plans:
            caps=configuration(e,ps)
            for q in ps:
                if q>depth:break
                caps[q]=max(caps.get(q,0),grid)
            (d/'limits').write_text(''.join(f'{q} {v}\n' for q,v in sorted(caps.items())))
            pairs=[]
            for lo in positions:
                (d/'q').write_text(''.join(f'{x//ps[j]} {ps[j-1]}\n' for j in range(lo,lo+8)))
                r=sp.run([binary,'sizes',str(y),str(rank),str(d/'limits'),str(d/'q'),'/dev/null','/dev/null','37','2500000','jumps',str(cubic),'32'],text=True,capture_output=True,check=True)
                m=re.search(r'(\d+) trace nodes, (\d+) square jumps, (\d+) cubic jumps over (\d+) prime terms',r.stdout)
                pairs.append((int(m[1]),int(m[4])))
            print(f'e={e} grid={grid} depth={depth} cubic={cubic} rank={rank} starts={positions} nodes_terms={pairs}',flush=True)
if __name__=='__main__':run(int(sys.argv[1]),str(Path(sys.argv[2]).resolve()))
