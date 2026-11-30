"""Generate kernel-checked tables for the compact nine-vertex strategy."""
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import argparse
import collections

edges=list(combinations(range(9),2))
edge_id={e:i for i,e in enumerate(edges)}
identity=tuple(range(9))
def rev(p):
    z=[0]*9
    for i,j in enumerate(p):z[j]=i
    return tuple(z)
def transform(p,i):
    a,b=edges[i];return edge_id[tuple(sorted((p[a],p[b])))]
def pack(p):return sum(x<<(4*i) for i,x in enumerate(p))
def canon(r,b):
    labels=[0]*9; order=list(identity)
    for _ in identity:
        keys=[(labels[i],sum(1<<(4*labels[j]) for j in identity if i!=j and r>>(edge_id[tuple(sorted((i,j)))])&1),
              sum(1<<(4*labels[j]) for j in identity if i!=j and b>>(edge_id[tuple(sorted((i,j)))])&1)) for i in identity]
        order.sort(key=keys.__getitem__); rank={key:i for i,key in enumerate(sorted(set(keys)))}
        new=[rank[k] for k in keys]
        if new==labels or len(rank)==9:break
        labels=new
    perm=rev(order)
    out=tuple(sum(1<<transform(perm,i) for i in range(36) if m>>i&1) for m in (r,b))
    return out,perm
transpositions=[tuple(b if k==a else a if k==b else k for k in identity) for a,b in edges]
edge_perms={p:tuple(transform(p,i) for i in range(36)) for p in transpositions}

def expand(r,b,replies,states):
    stable=[p for p,im in edge_perms.items() if all((r>>i&1)==(r>>w&1)
            and (b>>i&1)==(b>>w&1) for i,w in enumerate(im))]
    rows={}
    for i,j in replies:
        child,p0=canon(r|1<<i,b|1<<j)
        assert child in states
        queue=collections.deque([(i,identity)]); visited={i}
        while queue:
            u,from_rep=queue.popleft()
            if u not in rows:
                reply=transform(from_rep,j)
                actual_to_canonical=tuple(p0[x] for x in rev(from_rep))
                transformed=tuple(sum(1<<transform(actual_to_canonical,x) for x in range(36) if s>>x&1)
                                  for s in (r|1<<u,b|1<<reply))
                assert transformed==child and u!=reply and ((r|b)>>reply&1)==0
                rows[u]=(reply,pack(actual_to_canonical),pack(rev(actual_to_canonical)),*child)
            for s in stable:
                v=edge_perms[s][u]
                if v not in visited:
                    queue.append((v,tuple(s[x] for x in from_rep)));visited.add(v)
    assert set(rows)=={i for i in range(36) if not ((r|b)>>i&1)}
    return rows

def generate(args):
    source=Path(args.certificate);out=Path(args.directory);out.mkdir(exist_ok=True,parents=True)
    parsed={}
    for line in source.read_text().splitlines():
        tag,rr,bb,*words=line.split(); key=(int(rr,16),int(bb,16))
        parsed[key]=(tag,words)
    branches=[(r,b,words) for (r,b),(tag,words) in parsed.items() if tag=='N']
    branches.sort(key=lambda t:(-t[0].bit_count(),t[0],t[1]))
    sh=0; proof=[];imports=[];ends=[];cur=0
    pre='import Branch\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nnamespace Erdos778\n'
    for pos,(r,b,words) in enumerate(branches):
        if pos%args.shard==0:
            proof=[pre];name=f'CheckBranches{sh:03d}';imports.append('import '+name);sh+=1
        depth=r.bit_count();k=36-2*depth-2
        rows=expand(r,b,[tuple(map(int,x.split(','))) for x in words],parsed)
        children=list(dict.fromkeys(val[-2:] for val in rows.values()));lookup={c:f'h{j}' for j,c in enumerate(children)}
        table='table_'+str(r)+'_'+str(b)
        proof.append(f'private def {table} : List ReplyRow := [\n  '+
                     ',\n  '.join('⟨'+','.join(map(str,(i,*v)))+'⟩' for i,v in sorted(rows.items()))+']\n')
        args_h=' '.join(f'({h} : Blocked {k} {a} {b2})' for (a,b2),h in lookup.items())
        term=', '.join(lookup[v[-2:]] for i,v in sorted(rows.items()))
        proof.append(f'theorem local_{r}_{b} {args_h} : Blocked {k+2} {r} {b} :=\n  branch_blocks (rows := {table}) (by decide +kernel) (by decide +kernel) ⟨{term}, trivial⟩\n')
        args_assembly=' '.join(('leaf_' if parsed[x][0]=='P' else 'node_')+str(x[0])+'_'+str(x[1]) for x in children)
        ends.append(f'theorem node_{r}_{b} : Blocked {k+2} {r} {b} :=\n  local_{r}_{b} {args_assembly}\n')
        if pos%args.shard==args.shard-1 or pos==len(branches)-1:
            (out/(name+'.lean')).write_text('\n'.join(proof)+'\nend Erdos778\n')
        if args.limit and pos+1>=args.limit:break
    if not args.limit:
        end='\n'.join(imports+['import LeafAll','namespace Erdos778','open OMA.S_erdos_778']+ends)
        end+='''\n\ntheorem bob_wins_nine : ¬ AliceForces (edges 9).card (∅ : Finset (Sym2 (Fin 9))) ∅ := by
  apply nine_of_blocking
  have hc : (edges 9).card = 36 := by decide +kernel
  have he : decode 0 = ∅ := by decide +kernel
  rw [hc]
  simpa only [he] using (show ¬ ForcesFour 36 (decode 0) (decode 0) from node_0_0)
#print axioms bob_wins_nine
end Erdos778
'''
        (out/'Nine.lean').write_text(end)
    print('branch tables', min(args.limit or len(branches),len(branches)), 'in',sh,'shards',flush=True)
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('certificate');a.add_argument('directory')
    a.add_argument('--shard',default=20,type=int);a.add_argument('--limit',type=int)
    generate(a.parse_args())
