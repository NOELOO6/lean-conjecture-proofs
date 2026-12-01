"""Generate bounded, human-readable diagnostics for a concrete failed replay page."""
from pathlib import Path
import sys
def write(root,base,e):
    t=f'''import {root}Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.{root}
open FiroozCount.{base}
def describe (i : ℕ) :=
  let n:=rows i
  (i,n.x,n.p,n.prev,n.val,n.left,n.right,test i)
def misses := (List.range 1792).filter (fun i=>!(test i))
#eval (misses.take 6).map describe
#eval (List.range 6).map (fun i=>describe (512+32*i))
end FiroozCount.{root}
'''
    Path('DirectDiagnostics.lean').write_text(t)
if __name__=='__main__':write(sys.argv[1],sys.argv[2],int(sys.argv[3]))
