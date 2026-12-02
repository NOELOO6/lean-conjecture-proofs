"""Turn exact sparse prime counts into an interval sum of genuine least-prime-factor losses."""
from pathlib import Path
from render_census_bounds import points
from render_forest import emit
from render_ranges import paired
import sys

def write(w,table,low,high,x,y,rank_mod,rank_ns,rank_cap,source,source_ns):
    w=Path(w)
    rows=sorted((r for r in points(Path(table)) if low<=r[2]<=high),key=lambda r:r[1])
    lo=rows[0][1];end=rows[-1][1]+1;assert [r[1] for r in rows]==list(range(lo,end))
    ns=f'ConfirmedUpper{lo}To{end}';func=f'(fun i=>primeLoss {x} {y} (Nat.nth Nat.Prime i))'
    segment=[];mods=[]
    def combine(a,b):
        l,m,u,h=a;k,t,v,g=b;assert m==k
        label=f'sum{l}To{t}'
        out.extend([f'theorem {label} : linearSum {func} {l} {t-l}={u+v} :=',
          f'  join_loss_values (f:={func}) (a:={l}) (b:={m}) (n:={m-l}) (m:={t-m}) (total:={t-l}) (v:={u}) (w:={v}) (value:={u+v}) (by decide) (by decide) (by decide) {h} {g}'])
        return l,t,u+v,label
    for part in range(0,len(rows),32):
        chunk=rows[part:part+32];out=[];leaves=[]
        for q,i,b,rank,loss in chunk:
            assert x//q==b-1 and q<=y and x<q**3 and 1+(rank-i)==loss and q-1<=rank_cap
            out.extend([f'theorem term{i} : linearSum {func} {i} 1={loss} := by',
                f'  apply single_loss_value (f:={func})',
                f'  exact upper_nth_loss (x:={x}) (y:={y}) (q:={q}) (i:={i}) (t:={b-1}) (r:={rank}) (value:={loss})',
                f'    ((fastPrime_spec {q}).mp (by decide +kernel))',
                f'    (({rank_ns}.oracle {q-1} (by decide)).symm.trans (by decide +kernel))',
                f'    (by decide) {source_ns}.rank{q} (by decide) (by decide) (by decide) (by decide)'])
            leaves.append((i,i+1,loss,'term'+str(i)))
        segment.append(paired(leaves,combine));mod=ns+'Part'+str(part)
        emit(w,mod,ns,['UpperPrimeBand',rank_mod,source],out);mods.append(mod)
    out=[];a,b,v,theorem=paired(segment,combine)
    out.append(f'theorem total : linearSum {func} {lo} {end-lo}={v} := {theorem}')
    emit(w,ns+'Total',ns,mods,out)
    with (w/(ns+'Total.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.total\n')
    (w/(ns+'-files.txt')).write_text('\n'.join(mods+[ns+'Total'])+'\n')
    print(lo,end,v,ns,flush=True)
    return ns
if __name__=='__main__':
    lo,hi=map(int,sys.argv[1:3]);src=f'ConfirmedCensus{lo}To{hi}'
    write(Path.cwd(),sys.argv[3],lo,hi,10**16-1,861772,'Word14Table','WordCert14',1077203149,src,'_root_.'+src)
