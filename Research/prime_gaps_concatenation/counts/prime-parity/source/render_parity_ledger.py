"""Generate bounded kernel computations and balanced joins for the prime-power parity identity."""
from collections import defaultdict
from dataclasses import dataclass
from math import isqrt
from pathlib import Path
import argparse
import json

@dataclass(frozen=True)
class Interval:
    start: int
    length: int
    value: int
    proof: str

def render(exponent, hints, out):
    out.mkdir(parents=True,exist_ok=True)
    x=10**exponent-1
    s=isqrt(x)
    tag=f'DivisorParity{exponent}'
    leaves=[]
    joins=[]
    final=[]
    pieces=[]
    hard=defaultdict(list)
    groups=[]
    for line in hints.read_text().splitlines():
        kind,*values=line.split()
        row=list(map(int,values))
        if kind=='C':
            d,a,n,v=row
            hard[d].append((a,n,v))
        elif kind=='G':
            groups.append(row)
        else:
            raise ValueError(kind)
    assert groups[0][0]==1 and groups[-1][0]+groups[-1][1]==s+1
    assert all(r[0]+r[1]==t[0] for r,t in zip(groups,groups[1:]))
    def write(name,imports,statements):
        header=['import '+m for m in dict.fromkeys(['ParityLedger',*imports])]
        header+=['set_option maxHeartbeats 0','set_option maxRecDepth 100000','open FiroozCount FiroozCount.PrimeParity','namespace '+name]
        (out/(name+'.lean')).write_text('\n'.join(header+statements+['end '+name])+'\n')
    def prop(q,a,n,v):
        f=f'(fun j=>{q}/j)' if q else f'(contribution {x})'
        return f'linearSum {f} {a} {n}%2={v}'
    def tree(rows,q,lines,label='j'):
        if len(rows)==1:return rows[0]
        m=len(rows)//2
        l=tree(rows[:m],q,lines,label)
        r=tree(rows[m:],q,lines,label)
        assert l.start+l.length==r.start
        n=l.length+r.length
        v=l.value^r.value
        name=f'{label}{l.start}To{r.start+r.length}'
        form=(f'merge_at (f:=fun j=>{q}/j)' if q else f'merge_at (f:=contribution {x})')
        lines.append(f'private theorem {name} : {prop(q,l.start,n,v)} :=\n  {form} (a:={l.start}) (b:={r.start}) (m:={l.length}) (n:={r.length}) (total:={n}) (u:={l.value}) (v:={r.value}) (z:={v}) (by decide) (by decide) {l.proof} {r.proof} (by decide)')
        return Interval(l.start,n,v,name)
    first=[]
    for d,cs in sorted(hard.items()):
        q=x//(d*d)
        assert cs[0][0]==1 and cs[-1][0]+cs[-1][1]==isqrt(q)+1
        blocks=[]
        for i in range(0,len(cs),12):
            name=f'{tag}D{d}Part{i//12}'
            lines=[]; vals=[]
            for a,n,v in cs[i:i+12]:
                proof=f'c{a}'
                lines.append(f'private theorem {proof} : {prop(q,a,n,v)} :=\n  checked_chunk (q:={q}) (a:={a}) (n:={n}) (by decide) (by decide) (by decide +kernel)')
                vals.append(Interval(a,n,v,proof))
            b=tree(vals,q,lines)
            lines.append(f'theorem checked : {prop(q,b.start,b.length,b.value)} := {b.proof}')
            write(name,[],lines);leaves.append((name,b.length))
            blocks.append(Interval(b.start,b.length,b.value,name+'.checked'))
        name=f'{tag}D{d}Root'
        lines=[];full=tree(blocks,q,lines)
        lines.append(f'theorem checked : {prop(None,d,1,full.value)} :=\n  early_single (x:={x}) (d:={d}) (q:={q}) (b:={full.value}) (by decide +kernel) (by decide) (half_from_chunks (q:={q}) (s:={isqrt(q)}) (v:={full.value}) (by decide +kernel) {full.proof})')
        write(name,[b.proof.split('.')[0] for b in blocks],lines);joins.append(name)
        first.append(Interval(d,1,full.value,name+'.checked'))
    # Limit work in each decide proof, separately from the number of declarations per module.
    batches=[];active=[];mass=0
    def flush():
        nonlocal active,mass
        if active:batches.append((active,mass))
        active=[];mass=0
    for d,n,q,good,v in groups:
        if d in hard:
            assert n==1 and good==1
            flush();continue
        work=isqrt(q) if good%2 else 0
        if active and ((active[0][0]-1)//32768!=(d-1)//32768 or mass+work>131072 or len(active)>=96):flush()
        active.append((d,n,v));mass+=work
    flush()
    total_groups=0
    for i in range(0,len(batches),8):
        chunk=batches[i:i+8];name=f'{tag}Groups{i//8}'
        lines=[];seen=set();weight=0
        for rows,mass in chunk:
            d=rows[0][0];end=rows[-1][0]+rows[-1][1];base=1+(d-1)//32768*32768
            w=min(32768,s+1-base);limit=max(2,isqrt(base+w-1))
            if base not in seen:
                lines += [f'def mask{base} : ℕ := eval% squareRows {base} {w} {limit-1}',
                          f'private theorem ok{base} : squareRows {base} {w} {limit-1}=mask{base} := by decide +kernel']
                seen.add(base);weight+=20000+12*limit
            v=0
            for _,_,b in rows:v^=b
            widths=[n for _,n,_ in rows]
            proof=f'group{d}'
            lines.append(f'theorem {proof} : {prop(None,d,end-d,v)} :=\n  window_at (a:={d}) (n:={end-d}) (v:={v}) (x:={x}) (base:={base}) (w:={w}) (stop:={end-base}) (off:={d-base}) (limit:={limit}) {widths} (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) ok{base} (by decide +kernel)')
            pieces.append(Interval(d,end-d,v,name+'.'+proof))
            weight+=mass+100*len(rows)
            total_groups+=len(rows)
        write(name,['Mathlib.Tactic.Eval'],lines)
        leaves.append((name,weight))
    pieces=sorted(first+pieces,key=lambda z:z.start)
    top=[]
    for i in range(0,len(pieces),32):
        rows=pieces[i:i+32];name=f'{tag}Join{i//32}'
        lines=[];total=tree(rows,None,lines)
        lines.append(f'theorem checked : {prop(None,total.start,total.length,total.value)} := {total.proof}')
        write(name,[r.proof.split('.')[0] for r in rows],lines)
        joins.append(name)
        top.append(Interval(total.start,total.length,total.value,name+'.checked'))
    lines=[];complete=tree(top,None,lines)
    assert (complete.start,complete.length)==(1,s)
    name=tag+'Sum'
    lines.append(f'theorem checked : {prop(None,1,s,complete.value)} := {complete.proof}')
    write(name,[z.proof.split('.')[0] for z in top],lines);joins.append(name)
    h={5:108,14:670121,15:1962689}[exponent]
    answer=complete.value^(h%2)
    root=tag+'End'
    lines=[f'theorem prime_parity : ({x}:ℕ).primeCounting%2={answer} :=',
           f'  prime_parity_from_sum (s:={s}) (by decide +kernel) (by decide) {name}.checked FiroozCount.CheckedPrimePowers{exponent}.higher (by decide)',
           f'#print axioms prime_parity']
    write(root,[name,'CheckedPrimePowers'+str(exponent)],lines);final.append(root)
    manifest={'leaves':leaves,'joins':joins,'final':final,'squarefree_sums':total_groups,
              'prime_power_parity':complete.value,'prime_parity':answer}
    (out/f'parity-{exponent}-modules.json').write_text(json.dumps(manifest,indent=2)+'\n')
    print(f'10^{exponent}: {len(leaves)} independently checkable modules, {len(joins)} joins, {len(pieces)} contiguous intervals, parity hint {answer}')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('exponent',type=int,choices=[5,14,15]);p.add_argument('hints',type=Path);p.add_argument('out',type=Path)
    args=p.parse_args();render(args.exponent,args.hints,args.out)
