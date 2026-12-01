from pathlib import Path
import math,re,sys
from render_ranges import paired
w=Path(__file__).parent
def make(e,kind,method="Dag",alpha="1"):
    namespace = ("D" if method=="Dag" else method)+str(e)
    stem=f'{kind}{e}';ns=('WordCert' if kind=='Word' else 'R')+str(e)
    x=10**e-1;r=math.isqrt(x);y=round(x**(1/3))
    while x>=(y+1)**3:y+=1
    y*=int(alpha)
    lim=max(r,x//(y+1))
    ph=int(re.search(r'\.factorial=(\d+) :=',(w/f'{method}{e}Phi.lean').read_text())[1])
    qs=[]
    step_file=w/f"{kind.lower()}{e}-query-width.txt"
    step=int(step_file.read_text()) if step_file.exists() else 1024
    for i,lo in enumerate(range(y+1,r+1,step)):
        n=min(step,r+1-lo);qs.append((lo,n,f'{ns}.qv{i}',f'{ns}.qc{i}'))
    mods=(w/f'{kind.lower()}{e}-pairs.txt').read_text().split()
    out=[f'import {method}{e}Phi']+['import '+m for m in mods]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace FiroozCount.{namespace}']
    def merge(a,b):
        l,z,v,h=a;l2,t,v2,h2=b;assert l+z==l2
        n=f'j{l}_{t+z}'
        out.extend([f'def {n} := {v2}+{v}',f'theorem c{n} : querySum {ns}.sel {ns}.valAt {l} {z+t}={n} :=',
          f'  join_query {ns}.sel {ns}.valAt {l} {z} {t} {v2} {v} {h2} {h}'])
        return l,z+t,n,'c'+n
    _,_,sum_,proof=paired(qs,merge)
    oracle_name=ns+'.pc' if method=='Lmo' and kind=='Word' else 'pc'
    oracle_proof=ns+'.oracle' if method=='Lmo' and kind=='Word' else 'ranks'
    out+= [f'theorem final_sum : {ph}+{oracle_name} {y}-1-({sum_}+triangleFast ({oracle_name} {y})-triangleFast ({oracle_name} {r}))=Firoozbakht.tabulated {e} := by decide +kernel',
       f'theorem count : ({x}:ℕ).primeCounting=Firoozbakht.tabulated {e} :=',
       f'  count_frozen_root (x:={x}) (y:={y}) (r:={r}) (ph:={ph}) (val:=Firoozbakht.tabulated {e})',
       f'    (sums:={sum_}) (pc:={oracle_name}) (sel:={ns}.sel) {oracle_proof} (by decide +kernel) (by decide) (by decide)',
       f'    (by decide) (by decide) (by decide) (by decide) (by decide) {ns}.primes_match phi_result {proof} final_sum',
       f'theorem verified : Firoozbakht.below {e}=Firoozbakht.tabulated {e} :=',
       f'  count_boundary {e} {x} (Firoozbakht.tabulated {e}) (by decide) count',f'end FiroozCount.{namespace}',f'#print axioms FiroozCount.{namespace}.verified']
    (w/f'{method}{e}End.lean').write_text('\n'.join(out)+'\n')
if __name__=='__main__':make(int(sys.argv[1]),*sys.argv[2:])
