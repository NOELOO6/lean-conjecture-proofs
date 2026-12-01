"""Measure whole shared endpoint DAGs with hard limits on native memory."""
from bisect import bisect_right
from pathlib import Path
from tempfile import TemporaryDirectory
import re,subprocess as sp,sys
from render_forest import settings,configuration
from render_frozen import prime_counts
def run(e,binary):
    x,y,a,*_=settings(e);ps=[q for q,flag in enumerate(prime_counts(y)) if flag]
    # The 16th endpoint has larger graphs. Measure representative, disjoint blocks.
    rank=11603983879
    ranges=[(0,len(ps))] if e==15 else [(i,min(i+128,len(ps))) for i in [32,300,720,1220,3240,7800,17900,41000,68000]]
    for extent in [201523200,1006141440,2013265920]:
        with TemporaryDirectory() as tmp:
            d=Path(tmp);caps=configuration(e,ps)
            for p in ps:
                if p>7071:break
                caps[p]=max(caps.get(p,0),extent)
            (d/'limits').write_text(''.join(f'{q} {t}\n' for q,t in sorted(caps.items())))
            for lo,hi in ranges:
                if lo==0:
                    (d/'qs').write_text(f'{x} {ps[-1]}\n')
                else:
                    (d/'qs').write_text(''.join(f'{x//ps[j]} {ps[j-1]}\n' for j in range(lo,hi)))
                raw=sp.run([binary,'sizes',str(y),str(rank),str(d/'limits'),str(d/'qs'),'/dev/null','/dev/null','37','26000000','jumps','16','32'],capture_output=True,text=True)
                if raw.returncode and 'row budget' not in raw.stderr:raise RuntimeError(raw.stderr[-320:])
                line=raw.stdout.strip() if not raw.returncode else 'above 26000000 rows'
                print(f'e={e} extent={extent} ranks={rank} lo={lo} hi={hi}: {line}',flush=True)
if __name__=='__main__':run(int(sys.argv[1]),str(Path(sys.argv[2]).resolve()))
