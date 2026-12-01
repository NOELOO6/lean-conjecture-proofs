import CubicSurvivors
import Word5Table
import Lmo5Index
namespace FiroozCount.CubicExample
def sample := cubicCache WordCert5.pc Lmo5.atPrime 500 184
theorem hit : sample 4 11 500=some 104 := by decide +kernel
theorem miss : sample 1 11 500=none := by decide +kernel
theorem value : phi 500 (11:ℕ).factorial=104 :=
  (cubic_cache_ok (fun t h=>WordCert5.oracle t (by omega)) Lmo5.index_actual 4 11 500 104 hit).symm
end FiroozCount.CubicExample
#print axioms FiroozCount.CubicExample.value
