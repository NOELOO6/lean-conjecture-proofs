import Loss5DirectFrom7To42Check0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss5DirectFrom7To42
theorem sound (i : ℕ) (h : i<30) : (rows i).val=phi (rows i).x (rows i).p.factorial :=
  grid_sound Loss5.leaves Atlas5.valid Loss5.admissible Loss5.ranks Lmo5.index_actual (fun j hj=>b0 j (Nat.zero_le _) hj) i h
end FiroozCount.Loss5DirectFrom7To42
#print axioms FiroozCount.Loss5DirectFrom7To42.sound
