from pathlib import Path
import math,sys
from render_dag import balanced_choices
from render_ranges import paired
w=Path(__file__).parent
def make(prefix,y):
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
    ls=['import '+m for m in mods]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace FiroozCount.{prefix}',
        'def fpage (j : ℕ) := '+balanced_choices(groups,'j','0'),f'def fcode (n : ℕ) := readField (fpage (n/{size})) (32*(n%{size})) 32',
        'def factors : FactorLookup := ⟨fun n=>fcode n/4,fun n=>if fcode n%4=0 then 0 else if fcode n%4=1 then 1 else -1⟩',
        'def ftest (n : ℕ) := factors.check fastPrime n']
    blocks=[]
    for lo in range(0,y+1,256):
        hi=min(y+1,lo+256);b=f'fr{lo}'
        ls += [f'theorem fc{lo} : batchCheck ftest {lo} {hi-lo}=true := by decide +kernel',
               f'theorem {b} : (i : ℕ) → ({lo} ≤ i) → (i < {hi}) → ftest i=true := batchCheck_ok _ _ _ fc{lo}']
        blocks.append((lo,hi,b))
    def merge(a,b):
        l,m,h=a;n,r,t=b;assert m==n
        z=f'fr{l}_{r}';ls.append(f'theorem {z} : (i : ℕ) → ({l} ≤ i) → (i < {r}) → ftest i=true := check_join {h} {t}')
        return l,r,z
    _,_,cover=paired(blocks,merge)
    ls += [f'theorem factor_ok (n : ℕ) (fit : n≤{y}) : factors.least n=n.minFac ∧ factors.sign n=factorSign n :=',
           f'  factors.sound fastPrime (fun p _ h=>(fastPrime_spec p).mp h) (fun i hi=>{cover} i (Nat.zero_le _) (by omega)) n fit',
           f'end FiroozCount.{prefix}',f'#print axioms FiroozCount.{prefix}.factor_ok']
    out=prefix+'Factors';(w/(out+'.lean')).write_text('\n'.join(ls)+'\n');mods.append(out)
    (w/(prefix+'-factors.txt')).write_text('\n'.join(mods)+'\n')
if __name__=='__main__':make(sys.argv[1],int(sys.argv[2]))
