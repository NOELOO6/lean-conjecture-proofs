"""Generate one complete signed prime row and its independently indexed partner sum."""
from bisect import bisect_right
from pathlib import Path
import sys
from render_forest import generate,settings,emit
from render_frozen import prime_counts
def make(w,e,binary,r):
    x,y,*_=settings(e);ps=[q for q,flag in enumerate(prime_counts(y)) if flag]
    ns,lo,hi,total=generate(w,e,binary,0,len(ps),row=r)
    assert (lo,hi)==(bisect_right(ps,r),len(ps))
    mod=ns+'Row';base=f'Loss{e}'
    emit(w,mod,ns,['PrimeRowLoss',ns+'Total'],[
        f'theorem row_exact : crossed {x} {y} {r}=(-{total}:ℤ) := by',
        f'  have h:=prime_row_loss (x:={x}) (y:={y}) (r:={r}) (by decide) (by decide) (by decide) Lmo{e}.index_actual',
        f'  have a : ({r}:ℕ).primeCounting={lo} := ({base}.ranks {r} (by decide)).symm.trans (by decide +kernel)',
        f'  have b : ({y}:ℕ).primeCounting={hi} := ({base}.ranks {y} (by decide)).symm.trans (by decide +kernel)',
        f'  rw [a,b] at h;exact h.trans (by rw [total];decide)'])
    with (w/(mod+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.row_exact\n')
    (w/'middle-row-name.txt').write_text(ns+'\n')
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),sys.argv[2],int(sys.argv[3]))
