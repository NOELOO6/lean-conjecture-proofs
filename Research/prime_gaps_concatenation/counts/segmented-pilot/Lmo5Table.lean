import LazyRow
import Lmo5Factors
import Lmo5Index
import Word5Table
import LanePilotTable
import DagCount
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def pc := WordCert5.pc
def sel := primeBit
theorem ranks : ∀ t≤540,pc t=t.primeCounting := WordCert5.oracle
theorem bit_ok (n : ℕ) (h : n≤184) : sel n=decide n.Prime := primeBit_ok n h
theorem index_ok (n : ℕ) (fit : n≤184) (hp : n.Prime) : atPrime (pc n-1)=n := by
  rw [ranks n (by omega)];exact index_actual n fit hp
theorem topRank : pc 184=42 := by decide +kernel
end FiroozCount.Lmo5
