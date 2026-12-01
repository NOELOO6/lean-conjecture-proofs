import ParityLedger
import DivisorParity15D241Part0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount FiroozCount.PrimeParity
namespace DivisorParity15D241Root
theorem checked : linearSum (contribution 999999999999999) 241 1%2=0 :=
  early_single (x:=999999999999999) (d:=241) (q:=17217334412) (b:=0) (by decide +kernel) (by decide) (half_from_chunks (q:=17217334412) (s:=131214) (v:=0) (by decide +kernel) DivisorParity15D241Part0.checked)
end DivisorParity15D241Root
