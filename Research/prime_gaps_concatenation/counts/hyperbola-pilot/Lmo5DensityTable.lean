import Lmo5DensityData0
import Lmo5FactorLookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def rankPages : Array (Array ℕ) := #[dr0]
def smallRank (n : ℕ) := readField ((rankPages[n/2048]?.getD #[])[n/32%64]?.getD 0) (24*(n%32)) 24
end FiroozCount.Lmo5
