"""Generate the consecutive-prime loss theorem for verified, nonoverlapping bands."""
from pathlib import Path
import re, sys
name, expected = sys.argv[1:]
records=[]
lines=[]
loss="(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))"
for path in sorted(Path('.').glob('ConfirmedUpper*Total.lean')):
    text=path.read_text()
    namespace=re.search(r'^namespace FiroozCount\.(\w+)$',text,re.M)[1]
    match=re.search('theorem total : linearSum '+re.escape(loss)+r' (\d+) (\d+)=(\d+) :=',text)
    a,n,v=map(int,match.groups())
    records.append((a,n,v,namespace+'.total'))
    lines.append('import '+path.stem)
assert len(records)==int(expected)>0
records.sort()
lines+=['set_option maxHeartbeats 0','namespace FiroozCount.'+name]
def join(rows):
    if len(rows)==1:return rows[0]
    mid=len(rows)//2
    a,n,v,lhs=join(rows[:mid])
    b,m,w,rhs=join(rows[mid:])
    assert a+n==b
    label=f'band{a}To{b+m}'
    lines.extend([f'theorem {label} : linearSum {loss} {a} {n+m}={v+w} :=',
        f'  join_loss_values (f:={loss}) (a:={a}) (b:={b}) (n:={n}) (m:={m})',
        f'    (total:={n+m}) (v:={v}) (w:={w}) (value:={v+w}) (by decide) (by decide) (by decide) {lhs} {rhs}'])
    return a,n+m,v+w,label
a,n,v,h=join(records)
lines.extend([f'theorem total : linearSum {loss} {a} {n}={v} := {h}','end FiroozCount.'+name,'#print axioms FiroozCount.'+name+'.total'])
Path(name+'.lean').write_text('\n'.join(lines)+'\n')
print(a,n,v)
