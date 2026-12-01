"""Measure a disjoint cover of every nontrivial lower prime loss at 10^16."""
from pathlib import Path
from bisect import bisect_right
from tempfile import TemporaryDirectory
import os,re,sys,subprocess as sp
from render_forest import configuration
from render_frozen import prime_counts
w=Path(__file__).parent.resolve()
x=10**16-1;y=861772
primes=[q for q,flag in enumerate(prime_counts(y)) if flag]
lo=bisect_right(primes,37);hi=bisect_right(primes,215443)
def run(w,cap,size=384):
    os.environ['LOSS_GRID']='1000'
    qs=w/'packet.queries';lims=w/'packet.limits'
    lims.write_text(''.join(f'{q} {t}\n' for q,t in sorted(configuration(16,primes).items())))
    rows=[]
    def visit(a,b):
        qs.write_text(''.join(f'{x//primes[i]} {primes[i-1]}\n' for i in range(a,b)))
        proc=sp.run([binary,'sizes',str(y),str(cap),str(lims),str(qs),'/dev/null','/dev/null','37','1800000','jumps','16','32'],capture_output=True,text=True)
        if proc.returncode:
            if b-a<=1 or 'row budget' not in proc.stderr: raise RuntimeError(proc.stderr[-200:])
            m=(a+b)//2;visit(a,m);visit(m,b);return
        parsed=re.fullmatch(r'(\d+) queries, (\d+) trace nodes, (\d+) square jumps, (\d+) cubic jumps over (\d+) prime terms\n?',proc.stdout)
        if not parsed:raise ValueError(proc.stdout[:150])
        k,n,s,c,t=map(int,parsed.groups());assert b-a==k
        rows.append((a,b,n,s,c,t))
    for a in range(lo,hi,size):visit(a,min(a+size,hi))
    assert rows[0][0]==lo and rows[-1][1]==hi and all(a[1]==b[0] for a,b in zip(rows,rows[1:]))
    name=w/f'lower-{cap}.txt';name.write_text(''.join(' '.join(map(str,row))+'\n' for row in rows))
    print(cap,len(rows),'packets',sum(r[2] for r in rows),'rows',sum(r[4] for r in rows),'cubic jumps',sum(r[5] for r in rows),'prime terms',flush=True)
if __name__=='__main__':
    binary=str(Path(sys.argv[1]).resolve());d=Path(sys.argv[2]);d.mkdir(parents=True,exist_ok=True)
    for cap in map(int,sys.argv[3:]):run(d,cap)
