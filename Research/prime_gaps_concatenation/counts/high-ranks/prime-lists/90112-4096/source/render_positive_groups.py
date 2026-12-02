"""Generate one-sided prime-count proofs at the endpoints used by the full sieve."""
from bisect import bisect_left
import json
from pathlib import Path
import sys
from render_positive_census import primes,witnesses
from render_census_bounds import points


def groups(w,lo,hi,table,binary,span=122880,packet=8):
    requested=[r[2] for r in points(table) if lo<r[2]<hi]
    # The extra boundaries cap the product and modular inverse sizes in isolated Lean jobs.
    cuts=sorted(set([lo,hi,*requested,*range(lo+span,hi,span)]))
    rows=[];names=[]
    for start in range(0,len(cuts)-1,packet):
        sub=cuts[start:start+packet+1]
        seg=primes(sub[0],sub[-1])
        ns=f'PositiveBatch{sub[0]}To{sub[-1]}'
        out=['module','public import CensusTrialProduct','set_option maxHeartbeats 0','set_option maxRecDepth 100000',
             'open FiroozCount.PrimeBatch','namespace '+ns]
        facts=[]
        for i,(l,r) in enumerate(zip(sub,sub[1:])):
            hits=seg[bisect_left(seg,l):bisect_left(seg,r)]
            prop=f'Nat.count Nat.Prime {l}+{len(hits)} ≤ Nat.count Nat.Prime {r}'
            if hits:
                tree,inverse=witnesses(hits,l,binary)
                out += [f'private def group{i} : Batch := {tree}',f'private def inverse{i} : ℕ := {inverse}',
                    f'public theorem bound{i} : {prop} :=',
                    f'  count_lower (b:=group{i}) (divisor:=divisor) (product:=group{i}.eval.product) (inv:=inverse{i})',
                    '    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) rfl',
                    '    (by decide) (by decide) divisor_eq (by decide +kernel)']
            else:
                out += [f'public theorem bound{i} : {prop}  := empty_lower (a:={l}) (b:={r}) (by decide)']
            facts.append([l,r,len(hits),f'{ns}.bound{i}']);rows+=facts[-1:]
        out += ['end '+ns,f'#print axioms {ns}.bound{len(facts)-1}']
        (w/(ns+'.lean')).write_text('\n'.join(out)+'\n');(w/(ns+'.json')).write_text(json.dumps(facts)+'\n')
        names.append(ns)
    print(f'{len(names)} modules, {len(rows)} exact lower bounds, {sum(r[2] for r in rows)} listed primes',flush=True)
    return names


if __name__=='__main__':
    lo,hi=map(int,sys.argv[1:3])
    names=groups(Path.cwd(),lo,hi,Path(sys.argv[3]),Path(sys.argv[4]).resolve())
    Path(f'positive-{lo}-{hi}-files.txt').write_text('\n'.join(names)+'\n')
