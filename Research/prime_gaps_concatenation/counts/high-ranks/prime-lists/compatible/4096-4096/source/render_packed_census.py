"""Pack successive prime offsets into sixteen-bit fields for the kernel's product and order checks."""
from pathlib import Path
import json
from bisect import bisect_left
from render_positive_census import literal,primes,split
from render_census_bounds import points

def block_list(ps):
    parts=[];offset=0
    while offset<len(ps):
        size=min(512,1<<((len(ps)-offset).bit_length()-1))
        base=ps[offset]
        while ps[offset+size-1]-base>=32768:size//=2
        group=ps[offset:offset+size]
        if size>=8:
            packed=int.from_bytes(b''.join((v-base).to_bytes(2,'little') for v in group),'little')
            parts.append(f'(Blocks.packed {base} {size.bit_length()-4} {literal(packed)})')
        else:
            prev=base;bits=0
            for k,v in enumerate(group):
                gap=v-prev;assert 0<=gap<4096
                bits+=gap<<(12*k);prev=v+1
            parts.append(f'(Blocks.small (Batch.word {base} {size} 0x{bits:x}))')
        offset+=size
    return split(parts,lambda l,r:f'(Blocks.join {l} {r})')

def groups(w,lo,hi,table,binary=None,span=122880,packet=8):
    requested=[r[2] for r in points(table) if lo<r[2]<hi]
    cuts=sorted(set([lo,hi,*requested,*range(lo+span,hi,span)]))
    names=[];count=0
    for start in range(0,len(cuts)-1,packet):
        sub=cuts[start:start+packet+1]
        seg=primes(sub[0],sub[-1])
        ns=f'PositiveBatch{sub[0]}To{sub[-1]}'
        out=['module','public import CensusTrialProduct','public import CensusPackedList',
             'set_option maxHeartbeats 0','set_option maxRecDepth 100000',
             'open FiroozCount.PrimeBatch FiroozCount.PrimeBatch.PackedList','namespace '+ns]
        facts=[]
        for i,(l,r) in enumerate(zip(sub,sub[1:])):
            hits=seg[bisect_left(seg,l):bisect_left(seg,r)]
            count+=len(hits)
            prop=f'Nat.count Nat.Prime {l}+{len(hits)} ≤ Nat.count Nat.Prime {r}'
            if hits:
                out += [f'private def group{i} : Blocks := {block_list(hits)}',
                        f'public theorem bound{i} : {prop} :=',
                        f'  lower (b:=group{i}) (divisor:=divisor) (by decide) (by decide) divisor_eq (by decide +kernel)']
            else:out.append(f'public theorem bound{i} : {prop} := empty_lower (a:={l}) (b:={r}) (by decide)')
            facts.append([l,r,len(hits),f'{ns}.bound{i}'])
        out += ['end '+ns,f'#print axioms {ns}.bound{len(facts)-1}']
        (w/(ns+'.lean')).write_text('\n'.join(out)+'\n');(w/(ns+'.json')).write_text(json.dumps(facts)+'\n');names.append(ns)
    print(f'{len(names)} modules, {len(cuts)-1} interval bounds, {count} prime factors checked by packed products',flush=True)
    return names

if __name__=='__main__':
    import sys
    lo,hi=map(int,sys.argv[1:3])
    names=groups(Path.cwd(),lo,hi,Path(sys.argv[3]))
    Path(f'positive-{lo}-{hi}-files.txt').write_text('\n'.join(names)+'\n')
