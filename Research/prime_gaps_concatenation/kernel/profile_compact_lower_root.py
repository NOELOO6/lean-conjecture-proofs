"""Size a single shared partial-sieve proof for all 19,232 lower prime deletions."""
from pathlib import Path
from bisect import bisect_right
import os,subprocess as sp,sys,time
from render_frozen import prime_counts

w=Path(__file__).parent.resolve()
build=Path(sys.argv[1]).resolve();build.mkdir(parents=True,exist_ok=True)
levels=Path(sys.argv[2]).resolve()
primes=[q for q,flag in enumerate(prime_counts(861772)) if flag]
index=bisect_right(primes,215443);assert index==19244
x=10**16-1
queries=build/'single.queries';queries.write_text(f'{x} {primes[index-1]}\n')
exe=build/'trace';sp.run(['g++','-std=c++20','-O3',str(w/'linked_trace.cpp'),'-o',str(exe)],check=True)
with (build/'dimensions.txt').open('w',buffering=1) as out:
    for cap in [1077203149,2499993750,11603983879]:
        for jump in [128,512]:
            args=[str(exe),'sizes','861772',str(cap),str(levels),str(queries),'/dev/null','/dev/null','37','12000000','jumps','16',str(jump)]
            start=time.monotonic()
            run=sp.run(args,env=dict(os.environ,GRID_JUMP_BUDGET=str(jump)),capture_output=True,text=True,timeout=140)
            if run.returncode:
                if 'row budget' not in run.stderr:raise RuntimeError(run.stderr)
                line='more than 12 million rows'
            else:line=run.stdout.strip()
            msg=f'cap {cap} jump {jump} time {time.monotonic()-start:.1f} {line}';print(msg,flush=True);print(msg,file=out)
