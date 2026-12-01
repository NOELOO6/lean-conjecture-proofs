import Lmo5IndexCheck0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem index_actual (n : ℕ) (fit : n≤184) (hp : n.Prime) : atPrime (n.primeCounting-1)=n :=
  ix0.inverse rfl n (Nat.zero_le _) (by omega) hp
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.index_actual
