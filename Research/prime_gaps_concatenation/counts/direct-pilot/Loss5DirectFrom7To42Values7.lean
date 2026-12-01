import Loss5DirectFrom7To42Hints
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss5DirectFrom7To42
theorem l7 : linearSum (fun i=>primeLoss 99999 184 (Lmo5.atPrime i)) 7 32=7698 := optional_sum_ok good (by decide +kernel : optionalSum check 7 32=some 7698)
theorem l39 : linearSum (fun i=>primeLoss 99999 184 (Lmo5.atPrime i)) 39 3=192 := optional_sum_ok good (by decide +kernel : optionalSum check 39 3=some 192)
theorem s7_42 : linearSum (fun i=>primeLoss 99999 184 (Lmo5.atPrime i)) 7 35=7890 := by rw [show 35=32+3 by decide,linear_add,l7];change 7698+linearSum (fun i=>primeLoss 99999 184 (Lmo5.atPrime i)) 39 3=7890;rw [l39]
end FiroozCount.Loss5DirectFrom7To42
