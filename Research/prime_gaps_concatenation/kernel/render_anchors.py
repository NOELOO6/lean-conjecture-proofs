"""Generate full Legendre certificates at the two ends of the high prime-rank interval."""
from pathlib import Path
from mmap import mmap,ACCESS_READ
from math import isqrt
from bisect import bisect_right
import os,subprocess as sp,sys
import render_dag
from render_linked_trace import Rows
from render_forest import settings,input_name,configuration,emit
from render_frozen import prime_counts
def make(w,e,binary):
    w=Path(w).resolve();binary=Path(binary).resolve()
    lo,hi=(11001,30000) if e==5 else (11603927040,46415216640)
    _,y,_,_,cap,oracle,mod,atlas=settings(e)
    pre=f'CoveredRanks{e}';source=input_name(e)
    ps=[j for j,flag in enumerate(prime_counts(y)) if flag]
    bounds=configuration(e,ps);limits=w/'anchor.limits'
    limits.write_text(''.join(f'{q} {t}\n' for q,t in sorted(bounds.items())))
    targets=[lo-1,hi-1];roots=[isqrt(x) for x in targets]
    prev=[ps[bisect_right(ps,r)-1] for r in roots]
    (w/'anchor.queries').write_text(''.join(f'{x} {p}\n' for x,p in zip(targets,prev)))
    sp.run([str(binary),'forest',str(y),str(cap),str(limits),str(w/'anchor.queries'),str(w/'anchor.bin'),str(w/'anchor.answers'),'37','1000000','jumps','16','32'],check=True)
    records=[tuple(map(int,l.split())) for l in (w/'anchor.answers').read_text().splitlines()]
    assert len(records)==2
    render_dag.w=w
    with (w/'anchor.bin').open('rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as data:
        rows=Rows(data);n=len(rows)
        render_dag.write_trace(e,'Word',atlas,(oracle,mod,cap),targets[-1],y,cap,ps,0,0,rows,mixed=True,forest=(pre,source),compressed=True)
    lines=[]
    for label,x,r,p,rec in zip(['left','right'],targets,roots,prev,records):
        t,last,idx,value=rec;assert (t,last)==(x,p) and idx<n
        small=bisect_right(ps,r);result=value+small-1
        lines += [f'theorem {label} : ({x}:ℕ).primeCounting={result} := by',
           f'  have h:=sound {idx} (by decide)',
           f'  have coords : (rows {idx}).x={x} ∧ (rows {idx}).p={p} ∧ (rows {idx}).val={value} := by decide +kernel',
           '  rw [coords.1,coords.2.1,coords.2.2] at h',
           f'  have flat : ({p}:ℕ).primeCounting=({r}:ℕ).primeCounting := by',
           (f'    rw [←{source}.ranks {p} (by decide),←{source}.ranks {r} (by decide)];decide +kernel' if p!=r else '    rfl'),
           f'  have hphi:= (phi_flat (by decide : {p}≤{r}) flat {x}).symm.trans h.symm',
           f'  have small : ({r}:ℕ).primeCounting={small} := by rw [←{source}.ranks _ (by decide)];decide +kernel',
           f'  exact rank_from_rough (by decide) (by decide) (by decide) small hphi']
        print('anchor',label,x,r,idx,value,result,flush=True)
    m=pre+'End';emit(w,m,pre,[pre+'Phi','RankAnchor'],lines)
    with (w/(m+'.lean')).open('a') as f:
        for label in ('left','right'):f.write(f'#print axioms FiroozCount.{pre}.{label}\n')
    return pre
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),sys.argv[2])
