import Word5Table
import ListedQueries
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
open Wheel30
def qp0 : List ℕ := eval% decodeOffsets 185 0x8007e07a06c06206005c05605404e04804203803603002c02a02601a00e00c008006 23
def qv0 : ℕ := eval% sumValues valAt qp0
theorem qc0 : querySum sel valAt 185 132=qv0 :=
  certified_queries (lo:=184) (hi:=316) valAt oracle sel_ok (by decide) (by decide) qp0
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
end FiroozCount.WordCert5
