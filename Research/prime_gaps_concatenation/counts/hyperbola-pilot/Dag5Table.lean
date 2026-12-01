import Dag5Data0
import Inner5Table
import SparseExampleTable
import Dag5GapResult
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.D5
def pages (j : ℕ) : ℕ := pages0 j
def rows := pagedNode pages 64
def quick := instantPhi SparseExample.cache pc 316
theorem leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial :=
  fun _ _ _ h=>instantPhi_sound SparseExample.valid ranks h
def test := linkedNode quick gate rows
end FiroozCount.D5
