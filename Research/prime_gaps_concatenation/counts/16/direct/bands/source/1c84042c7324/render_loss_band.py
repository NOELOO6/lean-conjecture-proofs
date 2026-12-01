"""Join the original fully checked prime-loss sums using their literal endpoints."""
from pathlib import Path
import re,sys
from render_forest import emit
from render_ranges import paired

def make(w,e,edges):
    assert len(edges)>2 and edges==sorted(set(edges))
    w=Path(w)
    ns=f'JoinedLoss{e}From{edges[0]}To{edges[-1]}'
    blocks=[];modules=[];body=[];func=None
    for lo,hi in zip(edges,edges[1:]):
        prefix=f'Loss{e}DirectFrom{lo}To{hi}'
        mod=prefix+'Total';modules.append(mod)
        line=next(l for l in (w/(mod+'.lean')).read_text().splitlines() if l.startswith('theorem total :'))
        match=re.fullmatch(r'theorem total : linearSum (.+) (\d+) (\d+)=(\d+) := .+',line)
        fun,a,n,v=match.groups()
        assert int(a)==lo and int(n)==hi-lo and (func is None or fun==func)
        func=fun
        blocks.append((lo,hi,int(v),prefix+'.total'))
    def combine(left,right):
        lo,mid,v,first=left;m,hi,z,second=right;assert m==mid
        name=f'band{lo}To{hi}'
        body.append(f'theorem {name} : linearSum {func} {lo} {hi-lo}={v+z} := join_loss_values (n:={mid-lo}) (m:={hi-mid}) (by decide) (by decide) (by decide) {first} {second}')
        return lo,hi,v+z,name
    lo,hi,v,statement=paired(blocks,combine)
    emit(w,ns,ns,['JoinLossBands',*modules],body)
    with (w/(ns+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.{statement}\n')
    print(lo,hi,v,ns,flush=True)
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),list(map(int,sys.argv[2:])))
