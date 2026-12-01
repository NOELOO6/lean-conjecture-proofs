"""Generate compact public statements with private factor-product checks."""
from pathlib import Path
import re,sys
from render_census_packet import planes,lit,residues,tile
def ordinal(w,width):
    assert width>=8 and width&(width-1)==0
    ns=f'CapsuleOrd{width}'
    lines=['module','public import CapsuleCoordinates','set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace {ns}','open FiroozCapsule']
    size=8
    while size<=width:
        coords=[30*(i//8)+residues[i%8] for i in range(size)]
        root='coord' if size==width else f'coord{size}'
        proof='actual' if size==width else f'actual{size}'
        expose='@[expose] public' if size==width else 'private'
        public='public' if size==width else 'private'
        lines += [f'{expose} def {root} : List ℕ := '+lit(planes(coords)),
                  f'{public} theorem {proof} (i : ℕ) (h : i<{size}) : read {root} i=wheel i := by']
        if size==8:
            lines+= [f'  have t : ∀ j : Fin 8, read {root} j.val=wheel j.val := by decide +kernel','  exact t ⟨i,h⟩']
        else:
            lines+= [f'  exact double_coords (k:={size//16}) actual{size//2} (by decide) (by decide +kernel) i h']
        size*=2
    lines.append(f'end {ns}')
    (w/(ns+'.lean')).write_text('\n'.join(lines)+'\n')
def pack(w,width,starts,where=None):
    out=f'FactorPacket{width}At{starts[0]}';on=f'CapsuleOrd{width}'
    lines=['module','public import FactorCapsuleSpec','import FactorCapsule',f'import {on}','set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace {out}','open FiroozCapsule']
    for j,start in enumerate(starts):
        if where is None:
            base=tile(w,width,start)
            text=(w/(base+'Data.lean')).read_text();data=re.findall(r'^def (?:factors|complementary|mask) : (?:List ℕ|ℕ) := (.*)$',text,re.M)
        else:
            data=(where/f'{start}.txt').read_text().splitlines();data=['['+', '.join(x.split())+']' for x in data[:2]]+[data[2]]
        a,b,mask=data
        lines += [f'private def a{j} : List ℕ := {a}',f'private def b{j} : List ℕ := {b}',f'@[expose] public def mask{j} : ℕ := {mask}',
           f'public theorem good{j} : Covers {start} {width} mask{j} := by',
           f'  have eq : mask{j}=flags {width} a{j} b{j} := by decide +kernel',
           f'  rw [eq];exact covers {on}.actual (by decide) (by decide +kernel)']
    lines += [f'end {out}',f'#print axioms {out}.good{len(starts)-1}']
    (w/(out+'.lean')).write_text('\n'.join(lines)+'\n');return out
if __name__=='__main__':
    args=sys.argv
    if args[1]=='ordinal':ordinal(Path.cwd(),int(args[2]))
    else:pack(Path.cwd(),int(args[2]),list(map(int,args[3].split(','))),Path(args[4]) if len(args)>4 else None)
