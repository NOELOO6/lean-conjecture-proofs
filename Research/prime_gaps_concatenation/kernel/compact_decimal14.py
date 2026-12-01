"""Use the compact factorial-sieve graph and the original certified semiprime correction."""
from pathlib import Path
import json
import os
import subprocess
import sys

from render_forest import configuration
from render_frozen import prime_counts
from render_pair_total import create
from render_wheel import parameters

w=Path.cwd()
raw=Path(sys.argv[2]).resolve()
x,y,r,cap=parameters(14,2)

def hints():
    binary=w/'wheel-hints'
    subprocess.run(['g++','-std=c++20','-O3','wheel_hints.cpp','-o',binary],check=True)
    target=w/'wheel14-hints.txt'
    subprocess.run([binary,str(x),str(y),str(r),'32768',target],check=True)
    with target.open() as f:
        limit,lo,hi,total,_,_=map(int,f.readline().split())
    assert limit==cap
    correction=total+lo*(lo-1)//2-hi*(hi-1)//2
    return total,3204941750802-lo+1+correction

def prepare():
    raw.mkdir(parents=True,exist_ok=True)
    os.environ['LOSS_GRID']='1000'
    ps=[j for j,prime in enumerate(prime_counts(400000)) if prime]
    limits=configuration(15,ps)
    (raw/'limits').write_text(''.join(f'{q} {t}\n' for q,t in sorted(limits.items())))
    (raw/'query').write_text(f'{x} {max(q for q in ps if q<=y)}\n')
    total,expected=hints()
    exe=w/'compact-decimal-trace'
    subprocess.run(['g++','-std=c++20','-O3','linked_trace.cpp','-o',exe],check=True)
    env=dict(os.environ,PHI_LEDGER=str(raw/'receipts'),GRID_JUMP_BUDGET='256')
    args=['400000','2499993750',str(raw/'limits'),str(raw/'query'),str(raw/'nodes.bin'),str(raw/'answers'),'37','100000','jumps','16','256']
    subprocess.run([exe,'forest',*args],env=env,check=True)
    xx,p,n,v=map(int,(raw/'answers').read_text().split())
    assert (xx,p,n+1)==(x,92831,63456) and v==expected
    (raw/'parameters.json').write_text(json.dumps({'rank_bound':2499993750,'jump_width':256,'original_rough':expected,'rank_sum':total},indent=2)+'\n')
    print(f'{n+1} actual arithmetic rows agree with the independent shifted-sieve arithmetic, rough count {v}',flush=True)

def endpoint():
    total,value=hints()
    data=json.loads((raw/'parameters.json').read_text())
    assert (total,value)==(data['rank_sum'],data['original_rough'])
    parts=sorted(w.glob('Word14Q*.olean'),key=lambda f:int(f.stem.removeprefix('Word14Q')))
    assert parts
    (w/'word14-pairs.txt').write_text(''.join(f.stem+'\n' for f in parts))
    (w/'word14-query-width.txt').write_text('4096\n')
    create(w,14,2)
    (w/'CompactDecimal14End.lean').write_text(f'''import SharedLower14Rough
import Total14Result
import DagCount
namespace FiroozCount.CompactDecimal14
theorem count : ({x}:ℕ).primeCounting=Firoozbakht.tabulated 14 :=
  count_frozen_root (x:={x}) (y:={y}) (r:={r}) (ph:={value}) (val:=Firoozbakht.tabulated 14)
    (sums:={total}) (pc:=WordCert14.pc) (sel:=WordCert14.sel) WordCert14.oracle
    (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) (by decide) WordCert14.primes_match
    SharedLower14.rough WordCert14.total_queries (by decide +kernel)
theorem verified : Firoozbakht.below 14=Firoozbakht.tabulated 14 :=
  count_boundary 14 {x} (Firoozbakht.tabulated 14) (by decide) count
end FiroozCount.CompactDecimal14
#print axioms FiroozCount.CompactDecimal14.verified
''')

if sys.argv[1]=='prepare':prepare()
elif sys.argv[1]=='endpoint':endpoint()
else:raise ValueError(sys.argv[1])
