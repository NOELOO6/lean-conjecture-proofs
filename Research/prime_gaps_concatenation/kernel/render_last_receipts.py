"""Recompute the original twelve cubic leaves by an independent smaller Legendre forest."""
from pathlib import Path
from mmap import mmap,ACCESS_READ
from render_forest import settings,input_name,configuration,emit
from render_frozen import prime_counts
from render_linked_trace import Rows
import render_dag,subprocess as sp,sys

def make(w,e,binary,receipt_path,attach=True):
    w=Path(w).resolve();binary=Path(binary).resolve();pre='IndependentCubicLeaves'+str(e)
    _,y,_,_,cap,oracle,mod,atlas=settings(e);source=input_name(e)
    ps=[j for j,flag in enumerate(prime_counts(y)) if flag]
    bounds=configuration(e,ps);limits=w/'independent-cubic.limits'
    limits.write_text(''.join(f'{q} {t}\n' for q,t in sorted(bounds.items())))
    data=Path(receipt_path).read_bytes();assert len(data)>0 and len(data)%22==0
    recs=[]
    for j in range(0,len(data),22):
        r=data[j:j+22];row=[int.from_bytes(r[a:b],'little') for a,b in [(0,4),(4,11),(11,14),(14,21),(21,22)]]
        assert row[4]==4;recs.append(row)
    qfile=w/'independent-cubic.queries';out=w/'independent-cubic.answers';raw=w/'independent-cubic.bin'
    qfile.write_text(''.join(f'{x} {p}\n' for _,x,p,_,_ in recs))
    sp.run([str(binary),'forest',str(y),str(cap),str(limits),str(qfile),str(raw),str(out),'37','1000000','jumps','16','32'],check=True)
    records=[tuple(map(int,l.split())) for l in out.read_text().splitlines()];assert len(records)==len(recs)
    render_dag.w=w
    n=raw.stat().st_size//28
    if n:
        with raw.open('rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as data:
            rows=Rows(data);assert len(rows)==n
            render_dag.write_trace(e,'Word',atlas,(oracle,mod,cap),recs[-1][1],y,cap,ps,0,0,rows,mixed=True,forest=(pre,source),compressed=True)
    lg=f'SieveLedger{e}';lines=[];references=[]
    for (i,x,p,v,_),(t,prev,idx,val) in zip(recs,records):
        assert (t,prev,val)==(x,p,v)
        if idx==2**32-1:
            lines += [f'theorem value{i} : {v}=phi {x} ({p}:ℕ).factorial := {source}.leaves {x} {p} {v} (by decide +kernel)']
        else:
            assert idx<n
            lines += [f'theorem value{i} : {v}=phi {x} ({p}:ℕ).factorial := by',
               f'  have h:=sound {idx} (by decide)',
               f'  have coords : (rows {idx}).x={x} ∧ (rows {idx}).p={p} ∧ (rows {idx}).val={v} := by decide +kernel',
               '  simpa only [coords.1,coords.2.1,coords.2.2] using h']
        if attach:
            references+= [f'theorem receipt{i} : ({lg}.terms {i}).val=phi ({lg}.terms {i}).x ({lg}.terms {i}).p.factorial := by',
                f'  have c : ({lg}.terms {i}).x={x} ∧ ({lg}.terms {i}).p={p} ∧ ({lg}.terms {i}).val={v} := by decide +kernel',
                f'  rw [c.1,c.2.1,c.2.2];exact value{i}']
    emit(w,pre+'Values',pre,([pre+'Phi'] if n else [source+'Input']),lines)
    if attach:
        ids=[r[0] for r in recs];assert ids==list(range(ids[0],ids[-1]+1))
        references += [f'theorem last_values (i : ℕ) (h : {ids[0]} ≤ i) (t : i < {ids[-1]+1}) : ({lg}.terms i).val=phi ({lg}.terms i).x ({lg}.terms i).p.factorial := by']
        for j in ids[:-1]:references.extend([f'  by_cases c : i={j}',f'  · subst i;exact receipt{j}'])
        references+= [f'  have c : i={ids[-1]} := by omega',f'  subst i;exact receipt{ids[-1]}']
        emit(w,pre+'End',pre,[pre+'Values',lg+'Term'],references)
        with (w/(pre+'End.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{pre}.last_values\n')
    print(n,'independent sieve rows for',len(records),'terminal values',flush=True)
    return pre
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),sys.argv[2],sys.argv[3])
