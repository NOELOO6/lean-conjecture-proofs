"""Generate compact public statements with private factor-product checks."""
from pathlib import Path
import re,sys
from render_census_packet import planes,lit,residues,tile
def ordinal(w,width):
    coords=[30*(i//8)+residues[i%8] for i in range(width)]
    ns=f'CapsuleOrd{width}'
    code=(Path(__file__).parent/'DagPackets.lean').read_text()
    code=code[code.index('def batchCheck '):code.index('end FiroozCount')]
    lines=['module','public import FactorCapsule','set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace {ns}','open FiroozCapsule',
           '@[expose] public def coord : List ℕ := '+lit(planes(coords)),code,'private def test (i : ℕ) := decide (read coord i=wheel i)']
    intervals=[]
    for lo in range(0,width,64):
        hi=min(width,lo+64);name=f'v{lo}'
        lines.append(f'private theorem {name} : ∀ i, {lo}≤i → i<{hi} → test i=true := batchCheck_ok _ {lo} {hi-lo} (by decide +kernel)')
        intervals.append((lo,hi,name))
    while len(intervals)>1:
        out=[]
        for j in range(0,len(intervals),2):
            if j+1==len(intervals):out.append(intervals[j]);continue
            lo,mid,a=intervals[j];m,hi,b=intervals[j+1];assert mid==m
            name=f'v{lo}_{hi}';lines.append(f'private theorem {name} : ∀ i, {lo}≤i → i<{hi} → test i=true := check_join {a} {b}');out.append((lo,hi,name))
        intervals=out
    lines += [f'public theorem actual (i : ℕ) (h : i<{width}) : read coord i=wheel i := of_decide_eq_true ({intervals[0][2]} i (Nat.zero_le _) h)',f'end {ns}']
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
