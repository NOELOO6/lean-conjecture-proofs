import Lmo5IndexData0
import Lmo5FactorLookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def atPage (j : ℕ) := pages0 j
def atPrime (i : ℕ) := readField (atPage (i/64)) (24*(i%64)) 24
end FiroozCount.Lmo5
