"""Generate exact, replayable lower prime-loss traces at the ten-quadrillion endpoint."""
from pathlib import Path
from render_frozen import prime_counts
from render_forest import configuration
from bisect import bisect_right
from hashlib import sha256
import os,subprocess as sp,sys
def calculate(data,binary,shard,parts,out):
    out.mkdir(exist_ok=True,parents=True)
    windows=[list(map(int,l.split())) for l in data.read_text().splitlines()]
    x=10**16-1;y=861772;rank=1077203149
    ps=[j for j,flag in enumerate(prime_counts(y)) if flag]
    assert windows[0][0]==bisect_right(ps,37) and windows[-1][1]==bisect_right(ps,215443)
    assert all(a[1]==b[0] for a,b in zip(windows,windows[1:]))
    os.environ['LOSS_GRID']='1000'
    lims=out/'lower.limits'
    lims.write_text(''.join(f'{q} {t}\n' for q,t in sorted(configuration(16,ps).items())))
    with (out/f'lower-shard-{shard}.txt').open('w') as result:
        for i in range(shard,len(windows),parts):
            lo,hi,nn,square,cube,cnt=windows[i]
            name=f'lower-{lo}-{hi}';queries=out/(name+'.queries');answers=out/(name+'.answers')
            queries.write_text(''.join(f'{x//ps[j]} {ps[j-1]}\n' for j in range(lo,hi)))
            raw=out/'current.bin'
            proc=sp.run([str(binary),'forest',str(y),str(rank),str(lims),str(queries),str(raw),str(answers),'37','1800000','jumps','16','32'],capture_output=True,check=True)
            assert raw.stat().st_size==28*nn
            vals=[r.split() for r in answers.read_text().splitlines()]
            assert len(vals)==hi-lo and all((int(t),int(p))==(x//ps[j],ps[j-1]) for j,(t,p,_,_) in enumerate(vals,lo))
            digest=sha256()
            with raw.open('rb') as f:
                for block in iter(lambda:f.read(1<<20),b''):digest.update(block)
            subtotal=sum(int(v[-1]) for v in vals)
            result.write(f'{lo} {hi} {nn} {subtotal} {digest.hexdigest()}\n');result.flush()
            print(name,nn,'rows',subtotal,'prime losses',flush=True)
def join(data,dir,raw_points):
    ps=[j for j,b in enumerate(prime_counts(861772)) if b]
    expected=[l.split() for l in data.read_text().splitlines()]
    got=sorted((int(a),int(b),int(n),int(v),digest) for f in dir.rglob('lower-shard-*.txt') for l in f.read_text().splitlines() for a,b,n,v,digest in [l.split()])
    assert [r[:3] for r in got]==[tuple(map(int,r[:3])) for r in expected]
    combined=[(int(l.split()[0]),int(l.split()[1]),int(l.split()[4])) for l in raw_points.read_text().splitlines()[1:]]
    last=len(ps)-1
    assert [p for p,_,_ in combined]==list(reversed(ps[got[-1][1]:]))
    assert all(index==last-j for j,(_,index,_) in enumerate(combined))
    low=sum(r[3] for r in got);high=sum(v for _,_,v in combined)
    base=1487210121622571;phi=base-low-high
    print(f'Complete rough count at 10^16−1: {base} - {low} - {high} = {phi}; {len(got)} lower packets, {len(combined)} upper prime ranks')
    print(f'Remaining semiprime correction inferred from the independently published total: {phi+len(ps)-1-279238341033925}')
if __name__=='__main__':
    data=Path(sys.argv[2]).resolve()
    if sys.argv[1]=='run':calculate(data,Path(sys.argv[3]).resolve(),int(sys.argv[4]),int(sys.argv[5]),Path(sys.argv[6]))
    else:join(data,Path(sys.argv[3]),Path(sys.argv[4]))
