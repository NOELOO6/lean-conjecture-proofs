"""Preserve original receipt identifiers while grouping the numerical partial-sieve lookups."""
from collections import Counter
from mmap import mmap,ACCESS_READ
from pathlib import Path
from render_forest import emit
from render_revealed import checks,packed
import sys
def make(w,e,path,tile_count):
    w=Path(w)
    span,grid,y=(960,'Atlas5',184) if e==5 else (122880,'Grid50',400000)
    n=f'LookupGrid{e}First{tile_count}';frequency=Counter();total=0
    levels=Counter();small=[]
    with open(path,'rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as terms:
        for i in range(len(terms)//18):
            r=terms[18*i:18*(i+1)]
            if r[17]!=3:continue
            x=int.from_bytes(r[:7],'little');p=int.from_bytes(r[7:10],'little');tile=(x-1)//span
            frequency[tile]+=1;levels[tile,p]+=1;total+=1
            if tile_count>0 and tile<tile_count:small.append((tile,p,x,i,r))
        if tile_count<0:
            chosen=set(sorted(frequency)[:-tile_count])
            n=f'LookupGrid{e}FirstOccupied'+str(-tile_count)
            print('Covered original tiles',sorted(chosen),flush=True)
            for i in range(len(terms)//18):
                r=terms[18*i:18*(i+1)]
                if r[17]!=3:continue
                x=int.from_bytes(r[:7],'little');tile=(x-1)//span
                if tile in chosen:
                    p=int.from_bytes(r[7:10],'little');small.append((tile,p,x,i,r))
    if not small:raise RuntimeError('No grid terminals in selected complete interval')
    small.sort()
    dest=w/(n+'.bin')
    with dest.open('wb') as f:
        for _,_,_,i,r in small:f.write(i.to_bytes(4,'little')+r)
    print('All grid requests',total,'tile-and-prime pairs',len(levels),'selected requests',len(small),'selected pairs',len({(t,p) for t,p,_,_,_ in small}),flush=True)
    for k in (1,4,8,16,32,64,128,410,1640,8188):
        print('tiles below',k, sum(c for t,c in frequency.items() if t<k),'receipts',sum(t<k for t,p in levels),'tile-level pairs',flush=True)
    size,mods,pk=packed(w,n,'items',dest,176)
    gp='Loss5Input' if e==5 else 'Lmo15FactorLookup'
    b=n+'Table'
    emit(w,b,n,['LedgerLookups',gp,grid+'Table',*mods],[pk,'def node (i : ℕ) := decodeReceipt ((packedItem itemsPages 176 64 i) >>> 32)',
      f'def test (i : ℕ) := gridLeaf {grid}.cache Lmo{e}.primeBit {y} (node i)'])
    rt=checks(w,n,'Grid','test',size,[b],tile=256,packet=8)
    emit(w,n+'Verified',n,[rt],[f'theorem verified (i : ℕ) (h : i < {size}) : (node i).val = phi (node i).x (node i).p.factorial :=',
        f'  grid_leaf_ok {grid}.valid Lmo{e}.primeBit_ok (allGrid i h)'])
    with (w/(n+'Verified.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{n}.verified\n')
    (w/(n+'-inputs.txt')).write_text('\n'.join(mods+[b])+'\n')
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),sys.argv[2],int(sys.argv[3]))
