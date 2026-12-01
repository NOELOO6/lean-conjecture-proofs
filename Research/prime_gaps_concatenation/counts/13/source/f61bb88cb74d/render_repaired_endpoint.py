"""Join the checked semiprime correction to the independently checked rough count."""
from math import isqrt
from pathlib import Path
import re,subprocess as sp,sys
from render_wheel import parameters
from render_pair_total import create
def generate(w,e,binary):
    w=Path(w).resolve()
    alpha=4 if e==5 else 2
    x,y,r,_=parameters(e,alpha)
    width=256 if e==5 else 32768
    hints=w/f'wheel{e}-hints.txt'
    sp.run([str(Path(binary).resolve()),str(x),str(y),str(r),str(width),str(hints)],check=True)
    total=int(hints.open().readline().split()[3])
    source=(w/f'Dag{e}Phi.lean').read_text()
    m=re.search(r'theorem phi_result : phi (\d+) \((\d+):ℕ\)\.factorial=(\d+)',source)
    assert m and (int(m[1]),int(m[2]))==(x,y)
    value=int(m[3])
    orig=(w/f'Transfer{e}End.lean').read_text()
    files=re.findall(fr'^import (Word{e}Q[0-9]+)$',orig,re.M)
    assert files and all((w/(f+'.olean')).exists() for f in files)
    (w/f'word{e}-pairs.txt').write_text('\n'.join(files)+'\n')
    (w/f'word{e}-query-width.txt').write_text('4096\n')
    create(w,e,alpha)
    text=f'''import Dag{e}Phi
import Total{e}Result
import DagCount
namespace FiroozCount.Transfer{e}
open WordCert{e}
theorem count : ({x}:ℕ).primeCounting=Firoozbakht.tabulated {e} :=
  count_frozen_root (x:={x}) (y:={y}) (r:={r}) (ph:={value}) (val:=Firoozbakht.tabulated {e})
    (sums:={total}) (pc:=WordCert{e}.pc) (sel:=WordCert{e}.sel) WordCert{e}.oracle
    (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    WordCert{e}.primes_match D{e}.phi_result WordCert{e}.total_queries (by decide +kernel)
theorem verified : Firoozbakht.below {e}=Firoozbakht.tabulated {e} :=
  count_boundary {e} {x} (Firoozbakht.tabulated {e}) (by decide) count
end FiroozCount.Transfer{e}
#print axioms FiroozCount.Transfer{e}.verified
'''
    (w/f'CertifiedDecimal{e}.lean').write_text(text)
if __name__=='__main__':generate(Path.cwd(),int(sys.argv[1]),sys.argv[2])
