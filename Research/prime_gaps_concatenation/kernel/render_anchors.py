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
def make(w,e,binary,upper_count=0):
    w=Path(w).resolve();binary=Path(binary).resolve()
    lo,hi=(11001,30000) if e==5 else (11603927040,46415216640)
    _,y,_,_,cap,oracle,mod,atlas=settings(e)
    pre=(f'HighLossRanks{e}' if upper_count else f'CoveredRanks{e}');source=input_name(e)
    ps=[j for j,flag in enumerate(prime_counts(y)) if flag]
    bounds=configuration(e,ps);limits=w/'anchor.limits'
    limits.write_text(''.join(f'{q} {t}\n' for q,t in sorted(bounds.items())))
    if upper_count:
        top,cut=(3999999,184) if e==5 else (10**16-1,861772)
        qs=[q for q in ps if top<q**3 and q<=cut][:upper_count]
        assert len(qs)==upper_count
        targets=[top//q for q in qs]
        labels=['rank'+str(q) for q in qs]
    else:
        targets=[lo-1,hi-1];labels=['left','right']
    partial=os.environ.get('CENSUS_ANCHOR_TILES')
    if partial:
        assert not upper_count
        slices=list(map(int,partial.split(',')))
        assert slices==sorted(set(slices)) and slices[0]>=0
        span=30 if e==5 else 122880
        targets=[lo+span*t-1 for t in slices]
        assert targets[-1]<hi
        labels=['tile'+str(t) for t in slices]
        pre=os.environ.get('CENSUS_ANCHOR_NAME') or f'PrimeCensusAnchors{e}'
    roots=[isqrt(x) for x in targets]
    prev=[ps[bisect_right(ps,r)-1] for r in roots]
    (w/'anchor.queries').write_text(''.join(f'{x} {p}\n' for x,p in zip(targets,prev)))
    sp.run([str(binary),'forest',str(y),str(cap),str(limits),str(w/'anchor.queries'),str(w/'anchor.bin'),str(w/'anchor.answers'),'37','1000000','jumps','16','32'],check=True)
    records=[tuple(map(int,l.split())) for l in (w/'anchor.answers').read_text().splitlines()]
    assert len(records)==len(targets)
    render_dag.w=w
    with (w/'anchor.bin').open('rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as data:
        rows=Rows(data);n=len(rows)
        render_dag.write_trace(e,'Word',atlas,(oracle,mod,cap),targets[-1],y,cap,ps,0,0,rows,mixed=True,forest=(pre,source),compressed=True)
    lines=[]
    for label,x,r,p,rec in zip(labels,targets,roots,prev,records):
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
    if upper_count:
        values=[]
        for q,label,rec,r in zip(qs,labels,records,roots):
            actual=rec[3]+bisect_right(ps,r)-1
            prev_rank=bisect_right(ps,q-1)
            loss=1+actual-prev_rank
            values.append(loss)
            lines += [f'theorem loss{q} : primeLoss {top} {cut} {q}={loss} := by',
                f'  have sm : ({q}-1:ℕ).primeCounting={prev_rank} := by rw [←{source}.ranks _ (by decide)];decide +kernel',
                f'  have big : ({top}/{q}:ℕ).primeCounting={actual} := {label}',
                f'  rw [upper_direct_loss (pc:=Nat.primeCounting) (cap:={top}) (fun _ _=>rfl) (by decide) (by decide) (by decide) (by decide) (by decide),easyPhi,if_neg (by decide),sm,big]']
        lines += ['theorem sum_losses : '+' + '.join(f'primeLoss {top} {cut} {q}' for q in qs)+f' = {sum(values)} := by',
                  '  rw ['+', '.join('loss'+str(q) for q in qs)+']']
        print('exact losses',qs,values,sum(values),flush=True)
    m=pre+'End';emit(w,m,pre,[pre+'Phi','RankAnchor']+(['PortableJumps'] if upper_count else []),lines)
    with (w/(m+'.lean')).open('a') as f:
        for label in (['sum_losses'] if upper_count else labels):f.write(f'#print axioms FiroozCount.{pre}.{label}\n')
    return pre
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),sys.argv[2],int(sys.argv[3]) if len(sys.argv)>3 else 0)
