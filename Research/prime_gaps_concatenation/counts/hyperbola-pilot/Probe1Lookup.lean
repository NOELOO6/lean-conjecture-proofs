import Lmo5Index
import Lmo5Density
import HyperbolaRow
import LayerTotals
import ClippedRow
import Inner5Table
set_option maxHeartbeats 0
namespace FiroozCount.Lmo5
def Probe1Rank := preferDense smallRank InnerCert5.pc 46
theorem Probe1Rank_ok : ∀ t≤316,Probe1Rank t=t.primeCounting := by
  apply preferDense_ok (cut:=46) _ InnerCert5.oracle
  intro t h;apply small_rank_ok;omega
end FiroozCount.Lmo5
