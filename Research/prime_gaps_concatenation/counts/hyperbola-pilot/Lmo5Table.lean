import LazyRow
import Lmo5Factors
import Lmo5Index
import Inner5Table
import SparseExampleTable
import DagCount
import Lmo5Density
import ClusterHint
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def pc := preferDense smallRank InnerCert5.pc 184
def sel := primeBit
theorem ranks : ∀ t≤316,pc t=t.primeCounting := preferDense_ok small_rank_ok InnerCert5.oracle
theorem bit_ok (n : ℕ) (h : n≤184) : sel n=decide n.Prime := primeBit_ok n h
theorem index_ok (n : ℕ) (fit : n≤184) (hp : n.Prime) : atPrime (pc n-1)=n := by
  rw [ranks n (by omega)];exact index_actual n fit hp
theorem topRank : pc 184=42 := by decide +kernel
theorem actual_top : (184:ℕ).primeCounting=42 := (ranks 184 (by decide)).symm.trans topRank
end FiroozCount.Lmo5
