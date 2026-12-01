"""Measure the actual upper-sieve quotients before choosing an independent proof representation."""
from pathlib import Path
import json
import os
import subprocess as sp
import sys
import time
from bisect import bisect_right
from render_forest import configuration
from render_frozen import prime_counts

w=Path(__file__).parent.resolve()
build=Path(sys.argv[1]).resolve();build.mkdir(parents=True,exist_ok=True)
os.environ['LOSS_GRID']='1000'
exe=build/'trace'
sp.run(['g++','-std=c++20','-O3',str(w/'linked_trace.cpp'),'-o',str(exe)],check=True)
results=[]
for e,y,lower,cap,width in [(15,400000,100000,2499993750,256),(16,861772,215443,2499993750,128),(16,861772,215443,11603983879,128)]:
    primes=[q for q,flag in enumerate(prime_counts(y)) if flag]
    root=10**e-1
    levels=build/f'limits{e}'
    levels.write_text(''.join(f'{q} {t}\n' for q,t in sorted(configuration(e,primes).items())))
    start=bisect_right(primes,lower)
    cases=[('full',[(root,primes[-1])],14000000)]
    for offset in sorted({start,(3*start+len(primes))//4,(start+len(primes))//2,len(primes)-64}):
        cases.append((f'indices-{offset}-{offset+64}',[(root//primes[i],primes[i-1]) for i in range(offset,offset+64)],4000000))
    for label,qs,budget in cases:
        query=build/'query'
        query.write_text(''.join(f'{x} {p}\n' for x,p in qs))
        args=[str(exe),'sizes',str(y),str(cap),str(levels),str(query),'/dev/null','/dev/null','37',str(budget),'jumps','16',str(width)]
        begin=time.monotonic()
        result=sp.run(args,env=dict(os.environ,GRID_JUMP_BUDGET=str(width)),capture_output=True,timeout=140,text=True)
        if result.returncode and 'row budget' not in result.stderr:raise RuntimeError(result.stderr[:300])
        item=dict(e=e,cap=cap,cutoff=y,label=label,elapsed=round(time.monotonic()-begin,3),row_budget=budget,success=result.returncode==0,counts=(result.stdout+' '+result.stderr).strip())
        print(item,flush=True)
        results.append(item)
        (build/'measurements.json').write_text(json.dumps(results,indent=2)+'\n')
