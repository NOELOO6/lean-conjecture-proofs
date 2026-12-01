from pathlib import Path
import math,sys
from render_dag import balanced_choices
from render_ranges import paired
w=Path(__file__).parent
def make(prefix,y,packed_flags=False,flag_width=32768):
    least=list(range(y+1));least[0]=2
    for p in range(2,math.isqrt(y)+1):
        if least[p]==p:
            for n in range(p*p,y+1,p):
                if least[n]==n:least[n]=p
    mu=[1,1]+[0]*(y-1)
    for n in range(2,y+1):
        p=least[n];q=n//p;mu[n]= -mu[q] if q%p else 0
    size=128
    mods=[];groups=[]
    for base in range(0,y+1,size*32):
        i=base//(size*32);entries=[]
        for lo in range(base,min(y+1,base+size*32),size):
            z=0
            for n in reversed(range(lo,min(lo+size,y+1))):
                z=(z<<32)+(least[n]<<2)+{0:0,1:1,-1:2}[mu[n]]
            entries.append((lo//size,hex(z)))
        name=f'{prefix}FactorData{i}'
        ls=['import FactorOracle','import DagPackets',f'namespace FiroozCount.{prefix}',
            f'def fa{i} (j : ℕ) := '+balanced_choices(entries,'j','0'),f'end FiroozCount.{prefix}']
        (w/(name+'.lean')).write_text('\n'.join(ls)+'\n');mods.append(name);groups.append((base//size,f'fa{i} j'))
    depth=max(7,math.isqrt(y))
    expr=f'primeBits {y+1} 0 ((fastList {depth}).map (rowOf {y+1})) (flags (fastList {depth}))'
    ls=['import '+m for m in mods]+['import FactorBits','set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace FiroozCount.{prefix}',
        'def fpage (j : ℕ) := '+balanced_choices(groups,'j','0'),f'def fcode (n : ℕ) := readField (fpage (n/{size})) (32*(n%{size})) 32',
        'def factors : FactorLookup := ⟨fun n=>fcode n/4,fun n=>if fcode n%4=0 then 0 else if fcode n%4=1 then 1 else -1⟩',
        f'def primeMask : ℕ := eval% {expr}',f'theorem primeMask_ok : {expr}=primeMask := by decide +kernel',
        f'def primeBit (n : ℕ) := primeMask.testBit n',
        f'theorem primeBit_ok (n : ℕ) (fits : n≤{y}) : primeBit n=decide n.Prime := by',
        f'  have h:=buffer_bits (base:=0) (j:=n) (w:={y+1}) (y:={depth}) rfl primeMask_ok (by decide) (by omega) (by omega)',
        f'  exact Bool.eq_iff_iff.mpr (by simpa only [primeBit,Nat.zero_add,decide_eq_true_eq] using h)',
        'def ftest (n : ℕ) := factors.check primeBit n',f'end FiroozCount.{prefix}']
    if packed_flags:
        from render_flags import make as make_flags
        flag_module,flag_order=make_flags(w,prefix,y,flag_width)
        first=next(i for i,v in enumerate(ls) if v.startswith('def primeMask'))
        end=next(i for i,v in enumerate(ls) if v.startswith('def ftest'))
        ls=['import '+flag_module]+ls[:first]+ls[end:]
        mods.extend(flag_order)
    base=prefix+'FactorLookup';(w/(base+'.lean')).write_text('\n'.join(ls)+'\n');mods.append(base)
    blocks=[];shards=[]
    for baseIndex in range(0,y+1,1024):
        start_index=len(blocks)
        body=['import '+base,'set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace FiroozCount.{prefix}']
        for lo in range(baseIndex,min(y+1,baseIndex+1024),128):
            hi=min(y+1,lo+128);bname=f'fr{lo}'
            body += [f'theorem fc{lo} : batchCheck ftest {lo} {hi-lo}=true := by decide +kernel',
                f'theorem {bname} : (i : ℕ) → ({lo} ≤ i) → (i < {hi}) → ftest i=true := batchCheck_ok ftest {lo} {hi-lo} fc{lo}']
            blocks.append((lo,hi,bname))
        if packed_flags:
            def local(a,b):
                l,m,h=a;n,r,t=b;assert m==n
                name=f'local{l}_{r}'
                body.append(f'theorem {name} : (i : ℕ) → ({l} ≤ i) → (i < {r}) → ftest i=true := check_join (f:=ftest) (mid:={m}) {h} {t}')
                return l,r,name
            blocks[start_index:]=[paired(blocks[start_index:],local)]
        name=prefix+'FactorCheck'+str(baseIndex//1024);shards.append(name);mods.append(name)
        (w/(name+'.lean')).write_text('\n'.join(body+[f'end FiroozCount.{prefix}'])+'\n')
    ls=['import '+m for m in shards]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace FiroozCount.{prefix}']
    def merge(a,b):
        l,m,h=a;n,r,t=b;assert m==n
        z=f'fr{l}_{r}';ls.append(f'theorem {z} : (i : ℕ) → ({l} ≤ i) → (i < {r}) → ftest i=true := check_join (f:=ftest) (mid:={m}) {h} {t}')
        return l,r,z
    _,_,cover=paired(blocks,merge)
    ls += [f'theorem factor_ok (n : ℕ) (fit : n≤{y}) : factors.least n=n.minFac ∧ factors.sign n=factorSign n :=',
           f'  checked_factor_lookup factors primeBit {y} primeBit_ok {cover} n fit',
           f'end FiroozCount.{prefix}',f'#print axioms FiroozCount.{prefix}.factor_ok']
    out=prefix+'Factors';(w/(out+'.lean')).write_text('\n'.join(ls)+'\n');mods.append(out)
    (w/(prefix+'-factor-base.txt')).write_text('\n'.join(mods[:mods.index(base)+1])+'\n')
    (w/(prefix+'-factor-checks.txt')).write_text('\n'.join(shards)+'\n')
    (w/(prefix+'-factors.txt')).write_text('\n'.join(mods)+'\n')
if __name__=='__main__':make(sys.argv[1],int(sys.argv[2]))
