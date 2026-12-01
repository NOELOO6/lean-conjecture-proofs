"""Generate a small constant-time prime-counting lookup and independently certify every entry."""
from pathlib import Path
from bisect import bisect_left,bisect_right
from render_ranges import paired
def make(w,prefix,y,ps):
    w=Path(w)
    ns='FiroozCount.'+prefix
    def write(label,deps,ls):
        name=prefix+label
        (w/(name+'.lean')).write_text('\n'.join(['import '+d for d in deps]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]+ls+['end '+ns])+'\n')
        return name
    width=24
    assert len(ps)<1<<width
    per=32;data=[];objs=[];declarations=[]
    for group in range(0,y+1,per*64):
        blocks=[]
        for start in range(group,min(y+1,group+per*64),per):
            word=sum(bisect_right(ps,n)<<(width*(n-start)) for n in range(start,min(y+1,start+per)))
            blocks.append(hex(word))
        label='dr'+str(group//(per*64));declarations.append(label)
        data.append(write('DensityData'+str(group//(per*64)),['DensePrimeRanks'],[f'def {label} : Array ℕ := #['+','.join(blocks)+']']))
    base=write('DensityTable',data+[prefix+'FactorLookup'],[
        'def rankPages : Array (Array ℕ) := #['+','.join(declarations)+']',
        f'def smallRank (n : ℕ) := readField ((rankPages[n/{per*64}]?.getD #[])[n/{per}%64]?.getD 0) ({width}*(n%{per})) {width}'])
    objs.extend(data+[base])
    intervals=[];checks=[]
    for group in range(0,y+1,4096):
        lines=[]
        for lo in range(group,min(y+1,group+4096),256):
            hi=min(y+1,lo+256);a=bisect_left(ps,lo);b=bisect_left(ps,hi);name=f'dense{lo}'
            lines.extend([f'theorem {name} : DenseSegment smallRank {lo} {hi} {a} {b} :=',
                f'  dense_segment (bit:=primeBit) {lo} {hi-lo} {a} {b} (fun q _ h=>primeBit_ok q (by omega)) (by decide +kernel)'])
            intervals.append((lo,hi,a,b,name))
        checks.append(write('DensityCheck'+str(group//4096),[base],lines))
    lines=[]
    def combine(s,t):
        lo,mid,a,b,left=s;middle,hi,b0,c,right=t;assert (mid,b)==(middle,b0)
        name=f'dense{lo}_{hi}';lines.append(f'theorem {name} : DenseSegment smallRank {lo} {hi} {a} {c} := dense_join {left} {right}')
        return lo,hi,a,c,name
    _,_,_,_,proof=paired(intervals,combine)
    lines += [f'theorem small_rank_ok (n : ℕ) (h : n≤{y}) : smallRank n=n.primeCounting :=',
        f'  {proof}.values rfl n (by omega) (by omega)']
    end=write('Density',checks,lines)
    with (w/(end+'.lean')).open('a') as f:f.write(f'#print axioms {ns}.small_rank_ok\n')
    for stage,ls in [('dense-base',objs),('dense-base-data',data),('dense-base-end',[base]),('dense-checks',checks),('dense-final',[end])]:
        (w/(prefix+'-'+stage+'.txt')).write_text('\n'.join(ls)+'\n')
    return end
