import Lmo5DensityCheck0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem small_rank_ok (n : ℕ) (h : n≤184) : smallRank n=n.primeCounting :=
  dense0.values rfl n (by omega) (by omega)
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.small_rank_ok
