"""Measure checked direct prime losses across the entire range, retaining exact interval boundaries."""
from bisect import bisect_right
from pathlib import Path
from tempfile import TemporaryDirectory
import json,re,subprocess as sp,sys
from render_forest import settings,configuration
from render_frozen import prime_counts
from render_wheel import parameters
def run(e,binary,small=False):
    x,y,a,*_=settings(e)
    ps=[q for q,flag in enumerate(prime_counts(y)) if flag]
    start=bisect_right(ps,a);end=len(ps)
    plans=[(50380800,1077203149,32),(201523200,2499993750,0),(201523200,2499993750,32),(201523200,11603983879,32)]
    if small:plans=[(2880,316,32)]
    with TemporaryDirectory() as tmp:
        d=Path(tmp);caps=configuration(e,ps)
        for grid,rank,budget in plans:
            for q in ps:
                if q>7071:break
                caps[q]=max(caps.get(q,0),grid)
            (d/'limits').write_text(''.join(f'{q} {v}\n' for q,v in sorted(caps.items())))
            def measure(lo,hi):
                (d/'queries').write_text(''.join(f'{x//ps[j]} {ps[j-1]}\n' for j in range(lo,hi)))
                args=[binary,'sizes',str(y),str(rank),str(d/'limits'),str(d/'queries'),'/dev/null','/dev/null','37','3200000','jumps','16',str(budget)]
                proc=sp.run(args,text=True,capture_output=True)
                if proc.returncode:
                    if hi<=lo+1 or 'row budget' not in proc.stderr:raise RuntimeError(proc.stderr[-300:])
                    mid=(lo+hi)//2
                    return measure(lo,mid)+measure(mid,hi)
                nums=list(map(int,re.search(r'(\d+) trace nodes, (\d+) square jumps, (\d+) cubic jumps over (\d+) prime terms',proc.stdout).groups()))
                return [(lo,hi,*nums)]
            pivots=[start,end-8,*[bisect_right(ps,q) for q in [131,631,2000,5500,10000,30000,80000,200000,500000] if q<y]]
            for lo in sorted(set(pivots)):
                vals=measure(lo,min(end,lo+8));print(f'e={e} grid={grid} rank={rank} budget={budget} prime={ps[lo]} block={vals}',flush=True)
            if (grid,rank,budget)==plans[-1]:
                ranges=[]
                for lo in range(start,end,128):
                    ranges.extend(measure(lo,min(end,lo+128)))
                vals=[sum(r[j] for r in ranges) for j in range(2,6)]
                print(f'COMPLETE e={e} primes={end-start} tranches={len(ranges)} nodes={vals[0]} square={vals[1]} cubic={vals[2]} terms={vals[3]}',flush=True)
                Path(f'direct-{e}-intervals.json').write_text(json.dumps({'grid':grid,'rank':rank,'jump':budget,'ranges':ranges},separators=(',',':'))+'\n')
if __name__=='__main__':run(int(sys.argv[1]),str(Path(sys.argv[2]).resolve()),len(sys.argv)>3)
