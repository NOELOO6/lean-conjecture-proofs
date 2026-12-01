"""Generate the true shared partial-sieve DAG, then connect its verified root to a decimal endpoint."""
from pathlib import Path
from mmap import mmap,ACCESS_READ
from math import isqrt
import os,subprocess as sp,sys
import render_dag
from render_forest import settings,configuration,input_name,emit
from render_linked_trace import Rows
from render_frozen import prime_counts
from render_wheel import parameters
def run(w,e,binary):
    w=Path(w).resolve()
    x,y,a,p,cap,oracle,mod,atlas=settings(e)
    ps=[j for j,flag in enumerate(prime_counts(y)) if flag]
    base=input_name(e);ns=f'CompleteDirect{e}'
    bounds=configuration(e,ps);limits=w/'full-direct.limits'
    limits.write_text(''.join(f'{q} {t}\n' for q,t in sorted(bounds.items())))
    queries=w/'full-direct.queries';binfile=w/'full-direct.bin';answers=w/'full-direct.answers'
    queries.write_text(f'{x} {ps[-1]}\n')
    sp.run([str(Path(binary).resolve()),'forest',str(y),str(cap),str(limits),str(queries),str(binfile),str(answers),'37','26000000','jumps','16','32'],check=True)
    t,last,index,value=map(int,answers.read_text().split());n=binfile.stat().st_size//28
    assert (t,last,index)==(x,ps[-1],n-1)
    if e==5:assert value==10163
    if e==15:assert value==29844570422669+13935131024293-33860+1
    print(f'FULL e={e} x={x} y={y} rank={cap} phi={value} rows={n}',flush=True)
    render_dag.w=w
    with binfile.open('rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as data:
        render_dag.write_trace(e,'Word',atlas,(oracle,mod,cap),x,y,cap,ps,value,index,Rows(data),mixed=True,forest=(ns,base),compressed=True)
    name=ns+'Rough'
    emit(w,name,ns,[ns+'Phi'],[
        f'theorem phi_result : phi {x} ({y}:ℕ).factorial={value} := by',
        f'  have h:=sound {index} (by decide)',
        f'  have coords : (rows {index}).x={x} ∧ (rows {index}).p={last} ∧ (rows {index}).val={value} := by decide +kernel',
        '  rw [coords.1,coords.2.1,coords.2.2] at h',
        f'  have flat : ({last}:ℕ).primeCounting=({y}:ℕ).primeCounting := by',
        f'    rw [←{base}.ranks {last} (by decide),←{base}.ranks {y} (by decide)];decide +kernel',
        f'  exact (phi_flat (by decide : {last}≤{y}) flat {x}).symm.trans h.symm'])
    with (w/(name+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.phi_result\n')
    if e==5:
        src=(w/'Lmo5End.lean').read_text().replace('import Lmo5Phi','import '+name).replace('FiroozCount.Lmo5','FiroozCount.FullDirectEnd5').replace(' phi_result ',f' {ns}.phi_result ')
    elif e==15:
        r=isqrt(x)
        src=f'''import {name}
import Total15Result
import DagCount
namespace FiroozCount.FullDirectEnd15
open WordCert15
theorem count : ({x}:ℕ).primeCounting=Firoozbakht.tabulated 15 :=
  count_frozen_root (x:={x}) (y:={y}) (r:={r}) (ph:={value}) (val:=Firoozbakht.tabulated 15)
    (sums:=15839624880369) (pc:=WordCert15.pc) (sel:=WordCert15.sel) WordCert15.oracle
    (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    WordCert15.primes_match {ns}.phi_result WordCert15.total_queries (by decide +kernel)
theorem verified : Firoozbakht.below 15=Firoozbakht.tabulated 15 :=
  count_boundary 15 {x} (Firoozbakht.tabulated 15) (by decide) count
end FiroozCount.FullDirectEnd15
#print axioms FiroozCount.FullDirectEnd15.verified
'''
    else:raise ValueError(e)
    (w/f'FullDirectEnd{e}.lean').write_text(src)
if __name__=='__main__':run(Path.cwd(),int(sys.argv[1]),sys.argv[2])
