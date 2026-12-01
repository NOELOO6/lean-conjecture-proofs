"""Independently kernel-check a packed inverse list of primes in consecutive blocks."""
from pathlib import Path
import bisect
from render_dag import balanced_choices
from render_ranges import paired
w=Path(__file__).parent
def make(prefix,y,ps):
    modules=[]; groups=[]; ns=f'FiroozCount.{prefix}'
    def write(label,imports,body):
        name=prefix+label;modules.append(name)
        (w/(name+'.lean')).write_text('\n'.join(['import '+m for m in imports]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]+body+['end '+ns])+'\n')
        return name
    for g in range(0,len(ps),2048):
        entries=[]
        for start in range(g,min(g+2048,len(ps)),64):
            v=sum(q<<(24*i) for i,q in enumerate(ps[start:start+64]))
            entries.append((start//64,hex(v)))
        name='pages'+str(g//2048)
        write('IndexData'+str(g//2048),['IndexWalk'],[f'def {name} (j : ℕ) := '+balanced_choices(entries,'j','0')])
        groups.append((g//64,name+' j'))
    base=write('IndexBase',modules[:]+[prefix+'FactorLookup'],[
        'def atPage (j : ℕ) := '+balanced_choices(groups,'j','0'),
        'def atPrime (i : ℕ) := readField (atPage (i/64)) (24*(i%64)) 24'])
    base_names=modules[:];checks=[];intervals=[]
    for baseIndex in range(0,y+1,2048):
        body=[]
        for lo in range(baseIndex,min(y+1,baseIndex+2048),256):
            hi=min(y+1,lo+256);a=bisect.bisect_left(ps,lo);b=bisect.bisect_left(ps,hi)
            name=f'ix{lo}'
            body.extend([f'theorem {name} : IndexSegment atPrime {lo} {hi} {a} {b} :=',
                f'  walk_segment (flag:=primeBit) {lo} {hi-lo} {a} {b} (fun q _ h=>primeBit_ok q (by omega)) (by decide +kernel)'])
            intervals.append((lo,hi,a,b,name))
        checks.append(write('IndexCheck'+str(baseIndex//2048),[base],body))
    out=[]
    def merge(s,t):
        l,m,a,b,h=s;mid,r,b2,c,k=t;assert (m,b)==(mid,b2)
        nm=f'ix{l}_{r}';out.append(f'theorem {nm} : IndexSegment atPrime {l} {r} {a} {c} := index_join {h} {k}');return l,r,a,c,nm
    _,_,_,_,all_=paired(intervals,merge)
    out.extend([f'theorem index_actual (n : ℕ) (fit : n≤{y}) (hp : n.Prime) : atPrime (n.primeCounting-1)=n :=',
        f'  {all_}.inverse rfl n (Nat.zero_le _) (by omega) hp'])
    end=write('Index',checks,out)
    with (w/(end+'.lean')).open('a') as f:f.write(f'#print axioms {ns}.index_actual\n')
    for phase,ms in [('index-base',base_names),('index-checks',checks),('indices',modules)]:
        (w/f'{prefix}-{phase}.txt').write_text('\n'.join(ms)+'\n')
    return end
