from collections import defaultdict
from functools import lru_cache
from itertools import product
from pathlib import Path
import sys,subprocess,json,math
base=Path(__file__).parent
@lru_cache(None)
def factor(n):
    p=2;out=[]
    while p*p<=n:
        e=0
        while n%p==0:n//=p;e+=1
        if e:out.append((p,e))
        p+=1
    if n>1:out.append((n,1))
    return out
@lru_cache(None)
def divisors(n):return sorted(math.prod(xs) for xs in product(*[[p**j for j in range(e+1)] for p,e in factor(n)]))
def prepare(filename,prime_limit=31):
    classes={}; ps={}
    for row in sorted((tuple(map(int,r.split())) for r in (base/filename).read_text().splitlines())):
        m,r,*rest=row
        if any(p>prime_limit for p,e in factor(m)):continue
        if any((f,r%f) in classes for f in divisors(m)):continue
        classes[m,r]=row
        for p,e in factor(m):ps[p]=max(ps.get(p,0),e)
    return classes,ps

def build(filename,prime_limit=31):
    classes,ps=prepare(filename,prime_limit);vars={};clauses=[];rows=[]
    for p,e in ps.items():
        for j in range(e):
            clause=[]
            for value in range(p):
                key=(p,j,value);vars[key]=len(vars)+1;clause.append(vars[key]);
            clauses.append(clause);rows.append(None)
    for (m,r),row in classes.items():
        clauses.append([-vars[p,j,r//p**j%p] for p,e in factor(m) for j in range(e)]);rows.append(row)
    return classes,ps,vars,clauses,rows

def run(filename,limit):
    classes,ps,vars,clauses,rows=build(filename,limit); label=Path(filename).stem
    cad='/home/elo/Documents/Codex/2026-11-28/f/work/lean-4.33.1-linux/bin/cadical';f=base/(label+'.cnf');f.write_text('p cnf %d %d\n'%(len(vars),len(clauses))+''.join(' '.join(map(str,c))+' 0\n' for c in clauses));res=subprocess.run([cad,'-q',str(f)],capture_output=True,text=True,timeout=60)
    print(label,len(clauses),res.returncode,flush=True)
    if res.returncode==10:
        yes={int(v) for l in res.stdout.splitlines() if l.startswith('v ') for v in l[2:].split() if int(v)>0};residues={p:sum(next(k for k in range(p) if vars[p,j,k] in yes)*p**j for j in range(e)) for p,e in ps.items()};M=math.prod(p**e for p,e in ps.items());v=sum(r*(M//(p**ps[p]))*pow(M//(p**ps[p]),-1,p**ps[p]) for p,r in residues.items())%M;print('model',v,'period',M,'residues',residues,flush=True)
        assert all(v%m!=r for m,r in classes);(base/(label+'-model.json')).write_text(json.dumps(dict(t=v,M=M,residues=residues)))
    elif res.returncode!=20:raise RuntimeError(res.stderr[:100])
if __name__=='__main__':run(sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 31)
